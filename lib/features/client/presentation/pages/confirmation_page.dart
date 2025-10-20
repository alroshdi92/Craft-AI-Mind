import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:craft_mind_ai/core/models/workshop_model.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';
import 'package:craft_mind_ai/features/client/presentation/widgets/design_summary_card.dart';
import 'package:craft_mind_ai/core/services/design_request_service.dart';
import 'package:craft_mind_ai/core/services/workshop_service.dart';

class ConfirmationPage extends ConsumerStatefulWidget {

  const ConfirmationPage({
    super.key,
    this.designData,
  });
  final Map<String, dynamic>? designData;

  @override
  ConsumerState<ConfirmationPage> createState() => _ConfirmationPageState();
}

class _ConfirmationPageState extends ConsumerState<ConfirmationPage> {
  String _selectedWorkshopId = '';
  String _specialInstructions = '';
  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Design Request'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Design Summary
            if (widget.designData != null)
              DesignSummaryCard(designData: widget.designData!),
            
            const SizedBox(height: 24),

            // Workshop Selection
            Text(
              'Select Workshop',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildWorkshopSelection(),
            
            const SizedBox(height: 24),

            // Special Instructions
            Text(
              'Special Instructions (Optional)',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              onChanged: (value) => _specialInstructions = value,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Any specific requirements or notes for the workshop...',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 32),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _selectedWorkshopId.isEmpty || _isSubmitting 
                    ? null 
                    : _submitRequest,
                icon: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(_isSubmitting ? 'Submitting...' : 'Send Request'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkshopSelection() {
    return StreamBuilder<List<WorkshopModel>>(
      stream: ref.watch(workshopServiceProvider).getWorkshops(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final workshops = snapshot.data ?? [];
        if (workshops.isEmpty) {
          return const Text('No workshops available');
        }

        return Column(
          children: workshops.map((workshop) {
            return RadioListTile<String>(
              title: Text(workshop.name),
              subtitle: Text(workshop.address),
              value: workshop.id,
              groupValue: _selectedWorkshopId,
              onChanged: (value) {
                setState(() {
                  _selectedWorkshopId = value!;
                });
              },
            );
          }).toList(),
        );
      },
    );
  }

  Future<void> _submitRequest() async {
    if (widget.designData == null) return;

    setState(() => _isSubmitting = true);

    try {
      final designRequestService = ref.read(designRequestServiceProvider);
      
      final requestData = {
        'clientId': ref.read(authProvider).currentUser?.uid ?? '',
        'clientName': ref.read(authProvider).currentUser?.displayName ?? 'User',
        'workshopId': _selectedWorkshopId,
        'description': widget.designData!['description'] ?? '',
        'generatedImages': widget.designData!['generatedImages'] ?? [],
        'estimatedPrice': widget.designData!['estimatedPrice'] ?? 0.0,
        'estimatedTime': widget.designData!['estimatedTime'] ?? '',
        'materials': widget.designData!['materials'] ?? [],
        'dimensions': widget.designData!['dimensions'] ?? '',
        'specialInstructions': _specialInstructions,
        'status': 'pending',
        'createdAt': DateTime.now(),
      };

      await designRequestService.createDesignRequest(requestData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Design request submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        context.go('/home');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error submitting request: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }
}





