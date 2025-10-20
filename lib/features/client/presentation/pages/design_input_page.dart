import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:craft_mind_ai/features/client/presentation/widgets/input_method_card.dart';
import 'package:craft_mind_ai/core/services/ai_service.dart';

class DesignInputPage extends ConsumerStatefulWidget {
  const DesignInputPage({super.key});

  @override
  ConsumerState<DesignInputPage> createState() => _DesignInputPageState();
}

class _DesignInputPageState extends ConsumerState<DesignInputPage> {
  final TextEditingController _textController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();
  final SpeechToText _speechToText = SpeechToText();
  
  bool _isListening = false;
  String _recognizedText = '';
  List<String> _selectedImages = [];
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    await _speechToText.initialize();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Future<void> _startListening() async {
    if (!_isListening) {
      final bool available = await _speechToText.initialize();
      if (available) {
        setState(() {
          _isListening = true;
        });
        await _speechToText.listen(
          onResult: (result) {
            setState(() {
              _recognizedText = result.recognizedWords;
            });
          },
        );
      }
    } else {
      setState(() {
        _isListening = false;
      });
      await _speechToText.stop();
    }
  }

  Future<void> _pickImages() async {
    try {
      final List<XFile> images = await _imagePicker.pickMultiImage();
      setState(() {
        _selectedImages = images.map((image) => image.path).toList();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking images: $e'),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    }
  }

  Future<void> _processDesign() async {
    if (_textController.text.isEmpty && _selectedImages.isEmpty && _recognizedText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please provide a design description or upload images'),
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      final aiService = ref.read(aiServiceProvider);
      
      // Prepare design data
      final designData = {
        'description': _textController.text.isNotEmpty 
            ? _textController.text 
            : _recognizedText,
        'images': _selectedImages,
        'inputType': _selectedImages.isNotEmpty ? 'image' : 'text',
        'timestamp': DateTime.now().toIso8601String(),
      };

      // Process with AI service
      final result = await aiService.processDesignInput(designData);
      
      if (mounted) {
        context.go('/results', extra: result);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error processing design: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Design with AI'),
        actions: [
          if (_textController.text.isNotEmpty || _selectedImages.isNotEmpty || _recognizedText.isNotEmpty)
            TextButton(
              onPressed: _isProcessing ? null : _processDesign,
              child: _isProcessing
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Generate'),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Describe Your Dream Furniture',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Use text, voice, or images to describe what you want to create',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),

            // Input Methods
            Text(
              'Choose Input Method',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Text Input
            InputMethodCard(
              icon: Icons.edit,
              title: 'Text Description',
              subtitle: 'Describe your furniture in words',
              isSelected: _textController.text.isNotEmpty,
              onTap: () {
                _showTextInputDialog();
              },
            ),
            const SizedBox(height: 12),

            // Voice Input
            InputMethodCard(
              icon: _isListening ? Icons.mic : Icons.mic_none,
              title: 'Voice Description',
              subtitle: _recognizedText.isNotEmpty 
                  ? _recognizedText 
                  : 'Tap to record your description',
              isSelected: _recognizedText.isNotEmpty,
              onTap: _startListening,
            ),
            const SizedBox(height: 12),

            // Image Input
            InputMethodCard(
              icon: Icons.image,
              title: 'Image Upload',
              subtitle: _selectedImages.isNotEmpty 
                  ? '${_selectedImages.length} image(s) selected'
                  : 'Upload reference images',
              isSelected: _selectedImages.isNotEmpty,
              onTap: _pickImages,
            ),

            if (_selectedImages.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'Selected Images',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _selectedImages.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(right: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          _selectedImages[index],
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 100,
                              height: 100,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],

            const SizedBox(height: 32),

            // Generate Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _isProcessing ? null : _processDesign,
                icon: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Icon(Icons.auto_awesome),
                label: Text(_isProcessing ? 'Processing...' : 'Generate Design'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTextInputDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Describe Your Design'),
        content: TextField(
          controller: _textController,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Describe the furniture you want to create...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }
}







