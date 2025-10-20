import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:craft_mind_ai/core/services/contract_service.dart';
import 'package:craft_mind_ai/features/client/presentation/widgets/contract_details_card.dart';

class ContractPage extends ConsumerStatefulWidget {

  const ContractPage({
    super.key,
    required this.contractId,
  });
  final String contractId;

  @override
  ConsumerState<ContractPage> createState() => _ContractPageState();
}

class _ContractPageState extends ConsumerState<ContractPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contract Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              // Download contract PDF
            },
          ),
        ],
      ),
      body: StreamBuilder<ContractModel?>(
        stream: ref.watch(contractServiceProvider).getContract(widget.contractId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final contract = snapshot.data;
          if (contract == null) {
            return const Center(
              child: Text('Contract not found'),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ContractDetailsCard(contract: contract),
                const SizedBox(height: 24),

                // Contract Terms
                Text(
                  'Contract Terms',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildContractTerms(contract),

                const SizedBox(height: 24),

                // Approval Status
                _buildApprovalStatus(contract),

                const SizedBox(height: 32),

                // Action Buttons
                if (!contract.clientApproved || !contract.workshopApproved)
                  _buildActionButtons(contract),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContractTerms(ContractModel contract) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermRow('Project Description', contract.description),
            _buildTermRow('Price', '\$${contract.price.toStringAsFixed(2)}'),
            _buildTermRow('Delivery Time', contract.deliveryTime),
            _buildTermRow('Materials', contract.specifications['materials']?.join(', ') ?? ''),
            _buildTermRow('Dimensions', contract.specifications['dimensions'] ?? ''),
            _buildTermRow('Special Instructions', contract.specifications['specialInstructions'] ?? ''),
          ],
        ),
      ),
    );
  }

  Widget _buildTermRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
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

  Widget _buildApprovalStatus(ContractModel contract) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Approval Status',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildApprovalItem(
                    'Client Approval',
                    contract.clientApproved,
                    contract.clientApprovedAt,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildApprovalItem(
                    'Workshop Approval',
                    contract.workshopApproved,
                    contract.workshopApprovedAt,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApprovalItem(String title, bool approved, DateTime? approvedAt) {
    return Column(
      children: [
        Icon(
          approved ? Icons.check_circle : Icons.pending,
          color: approved ? Colors.green : Colors.orange,
          size: 32,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          approved ? 'Approved' : 'Pending',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: approved ? Colors.green : Colors.orange,
          ),
        ),
        if (approvedAt != null) ...[
          const SizedBox(height: 4),
          Text(
            'On ${_formatDate(approvedAt)}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildActionButtons(ContractModel contract) {
    return Row(
      children: [
        if (!contract.clientApproved) ...[
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _rejectContract(contract),
              icon: const Icon(Icons.close),
              label: const Text('Reject'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _approveContract(contract),
              icon: const Icon(Icons.check),
              label: const Text('Approve'),
            ),
          ),
        ] else ...[
          Expanded(
            child: Text(
              'Waiting for workshop approval',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.orange,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }

  Future<void> _approveContract(ContractModel contract) async {
    try {
      await ref.read(contractServiceProvider).approveContract(
        contract.id,
        isClientApproval: true,
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contract approved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error approving contract: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  Future<void> _rejectContract(ContractModel contract) async {
    final reason = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Contract'),
        content: const TextField(
          decoration: InputDecoration(
            labelText: 'Reason for rejection',
            hintText: 'Please provide a reason...',
          ),
          maxLines: 3,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final reason = (context.widget as AlertDialog).content as TextField;
              Navigator.pop(context, reason.controller?.text);
            },
            child: const Text('Reject'),
          ),
        ],
      ),
    );

    if (reason != null && reason.isNotEmpty) {
      try {
        await ref.read(contractServiceProvider).rejectContract(
          contract.id,
          reason,
          isClientRejection: true,
        );
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Contract rejected'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error rejecting contract: $e'),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      }
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}







