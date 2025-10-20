import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:craft_mind_ai/core/models/workshop_model.dart';
import 'package:craft_mind_ai/core/services/workshop_service.dart';
import 'package:craft_mind_ai/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:craft_mind_ai/features/auth/presentation/widgets/auth_button.dart';

class AddWorkshopPage extends ConsumerStatefulWidget {
  const AddWorkshopPage({super.key});

  @override
  ConsumerState<AddWorkshopPage> createState() => _AddWorkshopPageState();
}

class _AddWorkshopPageState extends ConsumerState<AddWorkshopPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _specialtiesController = TextEditingController();
  
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _ownerNameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _specialtiesController.dispose();
    super.dispose();
  }

  Future<void> _createWorkshop() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final workshop = WorkshopModel(
        id: '', // Will be set by Firestore
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        ownerId: '', // This should be set based on the selected owner
        ownerName: _ownerNameController.text.trim(),
        address: _addressController.text.trim(),
        phoneNumber: _phoneController.text.trim(),
        email: _emailController.text.trim(),
        imageUrls: [], // Images would be uploaded separately
        rating: 0.0,
        reviewCount: 0,
        specialties: _specialtiesController.text
            .split(',')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
        isActive: true,
        createdAt: DateTime.now(),
      );

      await ref.read(workshopServiceProvider).createWorkshop(workshop);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Workshop created successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error creating workshop: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Workshop'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Workshop Name
              AuthTextField(
                controller: _nameController,
                labelText: 'Workshop Name',
                prefixIcon: Icons.workspace_premium,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter workshop name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Description
              AuthTextField(
                controller: _descriptionController,
                labelText: 'Description',
                prefixIcon: Icons.description,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter description';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Owner Name
              AuthTextField(
                controller: _ownerNameController,
                labelText: 'Owner Name',
                prefixIcon: Icons.person,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter owner name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Address
              AuthTextField(
                controller: _addressController,
                labelText: 'Address',
                prefixIcon: Icons.location_on,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Phone Number
              AuthTextField(
                controller: _phoneController,
                labelText: 'Phone Number',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter phone number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Email
              AuthTextField(
                controller: _emailController,
                labelText: 'Email',
                prefixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Specialties
              AuthTextField(
                controller: _specialtiesController,
                labelText: 'Specialties (comma-separated)',
                prefixIcon: Icons.category,
                hintText: 'e.g., chairs, tables, cabinets',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter specialties';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Create Button
              AuthButton(
                text: 'Create Workshop',
                onPressed: _isLoading ? null : _createWorkshop,
                isLoading: _isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}





