import 'package:flutter/material.dart';

class ModificationPanel extends StatefulWidget {

  const ModificationPanel({
    super.key,
    required this.onModify,
    this.isProcessing = false,
  });
  final Function(Map<String, dynamic>) onModify;
  final bool isProcessing;

  @override
  State<ModificationPanel> createState() => _ModificationPanelState();
}

class _ModificationPanelState extends State<ModificationPanel> {
  final _modificationController = TextEditingController();
  String _selectedColor = 'Natural Wood';
  String _selectedStyle = 'Modern';
  String _selectedSize = 'Medium';

  final List<String> _colors = [
    'Natural Wood',
    'Dark Oak',
    'White',
    'Black',
    'Walnut',
  ];

  final List<String> _styles = [
    'Modern',
    'Classic',
    'Rustic',
    'Minimalist',
    'Industrial',
  ];

  final List<String> _sizes = [
    'Small',
    'Medium',
    'Large',
    'Extra Large',
  ];

  @override
  void dispose() {
    _modificationController.dispose();
    super.dispose();
  }

  void _applyModifications() {
    final modifications = {
      'description': _modificationController.text,
      'color': _selectedColor,
      'style': _selectedStyle,
      'size': _selectedSize,
    };

    widget.onModify(modifications);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Modify Design',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Description
            TextField(
              controller: _modificationController,
              decoration: const InputDecoration(
                labelText: 'Describe changes you want',
                hintText: 'e.g., Make it taller, add armrests, change color...',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),

            // Color Selection
            Text(
              'Color',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _colors.map((color) {
                return ChoiceChip(
                  label: Text(color),
                  selected: _selectedColor == color,
                  onSelected: (selected) {
                    setState(() {
                      _selectedColor = color;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Style Selection
            Text(
              'Style',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _styles.map((style) {
                return ChoiceChip(
                  label: Text(style),
                  selected: _selectedStyle == style,
                  onSelected: (selected) {
                    setState(() {
                      _selectedStyle = style;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Size Selection
            Text(
              'Size',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _sizes.map((size) {
                return ChoiceChip(
                  label: Text(size),
                  selected: _selectedSize == size,
                  onSelected: (selected) {
                    setState(() {
                      _selectedSize = size;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Apply Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: widget.isProcessing ? null : _applyModifications,
                icon: widget.isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Icon(Icons.refresh),
                label: Text(widget.isProcessing ? 'Regenerating...' : 'Apply Changes'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.secondary,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}






