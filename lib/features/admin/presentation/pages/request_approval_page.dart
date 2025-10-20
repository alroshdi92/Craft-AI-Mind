import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/models/design_request_model.dart';
import 'package:craft_mind_ai/core/services/design_request_service.dart';
import 'package:craft_mind_ai/features/admin/presentation/widgets/design_request_card.dart';

class RequestApprovalPage extends ConsumerWidget {
  const RequestApprovalPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Design Requests'),
      ),
      body: StreamBuilder<List<DesignRequestModel>>(
        stream: ref.watch(designRequestServiceProvider).getAllDesignRequests(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final requests = snapshot.data ?? [];
          if (requests.isEmpty) {
            return const Center(
              child: Text('No design requests found'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              final request = requests[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: DesignRequestCard(
                  request: request,
                  onApprove: () async {
                    await ref.read(designRequestServiceProvider).updateDesignRequest(
                      request.id,
                      {'status': 'approved'},
                    );
                  },
                  onReject: () async {
                    await ref.read(designRequestServiceProvider).updateDesignRequest(
                      request.id,
                      {'status': 'rejected'},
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





