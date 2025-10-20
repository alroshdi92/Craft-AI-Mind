import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:craft_mind_ai/features/client/presentation/widgets/design_image_card.dart';
import 'package:craft_mind_ai/features/client/presentation/widgets/modification_panel.dart';
import 'package:craft_mind_ai/core/services/ai_service.dart';

class ResultsPage extends ConsumerStatefulWidget {

  const ResultsPage({
    super.key,
    this.designData,
  });
  final Map<String, dynamic>? designData;

  @override
  ConsumerState<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends ConsumerState<ResultsPage> {
  List<String> _generatedImages = [];
  String _description = '';
  List<String> _suggestions = [];
  double _estimatedPrice = 0.0;
  String _estimatedTime = '';
  List<String> _materials = [];
  String _dimensions = '';
  bool _isRegenerating = false;

  @override
  void initState() {
    super.initState();
    _loadDesignData();
  }

  void _loadDesignData() {
    if (widget.designData != null) {
      setState(() {
        _generatedImages = List<String>.from(widget.designData!['generatedImages'] ?? []);
        _description = widget.designData!['description'] ?? '';
        _suggestions = List<String>.from(widget.designData!['suggestions'] ?? []);
        _estimatedPrice = (widget.designData!['estimatedPrice'] ?? 0.0).toDouble();
        _estimatedTime = widget.designData!['estimatedTime'] ?? '';
        _materials = List<String>.from(widget.designData!['materials'] ?? []);
        _dimensions = widget.designData!['dimensions'] ?? '';
      });
    }
  }

  Future<void> _regenerateDesign(Map<String, dynamic> modifications) async {
    setState(() => _isRegenerating = true);

    try {
      final aiService = ref.read(aiServiceProvider);
      final result = await aiService.regenerateDesign(
        widget.designData ?? {},
        modifications,
      );

      setState(() {
        _generatedImages = List<String>.from(result['generatedImages'] ?? []);
        _suggestions = List<String>.from(result['suggestions'] ?? []);
        _estimatedPrice = (result['estimatedPrice'] ?? _estimatedPrice).toDouble();
        _dimensions = result['dimensions'] ?? _dimensions;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error regenerating design: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isRegenerating = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Generated Design'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // Implement sharing functionality
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Generated Images
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Generated Designs',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: _generatedImages.isEmpty
                        ? const Center(
                            child: Text('No images generated'),
                          )
                        : ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _generatedImages.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 16),
                                child: DesignImageCard(
                                  imageUrl: _generatedImages[index],
                                  onTap: () {
                                    // Show full screen image
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),

          // Design Details
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    if (_description.isNotEmpty) ...[
                      Text(
                        'Description',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Specifications
                    Text(
                      'Specifications',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildSpecificationCard(),
                    const SizedBox(height: 16),

                    // AI Suggestions
                    if (_suggestions.isNotEmpty) ...[
                      Text(
                        'AI Suggestions',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ..._suggestions.map((suggestion) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lightbulb_outline,
                              color: Colors.amber[600],
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                suggestion,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      )),
                      const SizedBox(height: 16),
                    ],

                    // Modification Panel
                    ModificationPanel(
                      onModify: _regenerateDesign,
                      isProcessing: _isRegenerating,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  // Save design
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Design saved!')),
                  );
                },
                icon: const Icon(Icons.bookmark_outline),
                label: const Text('Save'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  context.go('/confirmation', extra: {
                    'generatedImages': _generatedImages,
                    'description': _description,
                    'estimatedPrice': _estimatedPrice,
                    'estimatedTime': _estimatedTime,
                    'materials': _materials,
                    'dimensions': _dimensions,
                  });
                },
                icon: const Icon(Icons.send),
                label: const Text('Send to Workshop'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecificationCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSpecRow('Price', '\$${_estimatedPrice.toStringAsFixed(0)}'),
            _buildSpecRow('Delivery Time', _estimatedTime),
            _buildSpecRow('Dimensions', _dimensions),
            if (_materials.isNotEmpty)
              _buildSpecRow('Materials', _materials.join(', ')),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}







