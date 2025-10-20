import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/models/workshop_model.dart';
import 'package:craft_mind_ai/core/services/workshop_service.dart';
import 'package:craft_mind_ai/features/admin/presentation/widgets/workshop_management_card.dart';
import 'package:craft_mind_ai/features/admin/presentation/pages/add_workshop_page.dart';

class WorkshopManagementPage extends ConsumerWidget {
  const WorkshopManagementPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workshop Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddWorkshopPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<List<WorkshopModel>>(
        stream: ref.watch(workshopServiceProvider).getWorkshops(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final workshops = snapshot.data ?? [];
          if (workshops.isEmpty) {
            return const Center(
              child: Text('No workshops found'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: workshops.length,
            itemBuilder: (context, index) {
              final workshop = workshops[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: WorkshopManagementCard(
                  workshop: workshop,
                  onEdit: () {
                    // Navigate to edit workshop page
                  },
                  onDelete: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete Workshop'),
                        content: const Text('Are you sure you want to delete this workshop?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context, false),
                            child: const Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pop(context, true),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                            ),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );

                    if (confirmed == true) {
                      await ref.read(workshopServiceProvider).deleteWorkshop(workshop.id);
                    }
                  },
                  onToggleStatus: () async {
                    await ref.read(workshopServiceProvider).updateWorkshop(
                      workshop.id,
                      {'isActive': !workshop.isActive},
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}





