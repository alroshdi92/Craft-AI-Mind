import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DesignSummaryCard extends StatelessWidget {

  const DesignSummaryCard({
    super.key,
    required this.designData,
  });
  final Map<String, dynamic> designData;

  @override
  Widget build(BuildContext context) {
    final images = List<String>.from(designData['generatedImages'] ?? []);
    final description = designData['description'] ?? '';
    final price = (designData['estimatedPrice'] ?? 0.0).toDouble();
    final time = designData['estimatedTime'] ?? '';
    final materials = List<String>.from(designData['materials'] ?? []);
    final dimensions = designData['dimensions'] ?? '';

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Design Summary',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Images
            if (images.isNotEmpty) ...[
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: images[index],
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            width: 120,
                            height: 120,
                            color: Colors.grey[200],
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 120,
                            height: 120,
                            color: Colors.grey[200],
                            child: const Icon(Icons.image),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Description
            if (description.isNotEmpty) ...[
              Text(
                'Description',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
            ],

            // Specifications
            Row(
              children: [
                Expanded(
                  child: _buildSpecItem(
                    context,
                    'Price',
                    '\$${price.toStringAsFixed(0)}',
                    Icons.attach_money,
                  ),
                ),
                Expanded(
                  child: _buildSpecItem(
                    context,
                    'Time',
                    time,
                    Icons.schedule,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            if (dimensions.isNotEmpty)
              _buildSpecItem(
                context,
                'Dimensions',
                dimensions,
                Icons.straighten,
              ),
            const SizedBox(height: 8),

            if (materials.isNotEmpty)
              _buildSpecItem(
                context,
                'Materials',
                materials.join(', '),
                Icons.build,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecItem(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.grey[600],
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}







