import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import 'dart:io';
import 'main_simple.dart';

class AIDesignerPage extends StatefulWidget {
  const AIDesignerPage({super.key});

  @override
  State<AIDesignerPage> createState() => _AIDesignerPageState();
}

class _AIDesignerPageState extends State<AIDesignerPage> with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  
  int _currentStep = 0; // 0: Workshop Selection, 1: Description, 2: Preview, 3: Send, 4: Chat
  String _selectedWorkshop = '';
  String _description = '';
  String _inputMethod = 'text'; // text, voice, camera, image
  bool _isGenerating = false;
  
  // Image functionality
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isProcessingImage = false;
  
  // Chat functionality
  List<Map<String, dynamic>> _chatMessages = [];
  final TextEditingController _chatController = TextEditingController();
  bool _isTyping = false;

  final List<Map<String, dynamic>> _workshops = [
    {
      'name': 'CRAFTMINI A',
      'description': 'Potted Plants Workshop',
      'color': const Color(0xFF8D6E63),
      'rating': 4.8,
      'products': 156,
    },
    {
      'name': 'Homebana',
      'description': 'Modern Furniture Design',
      'color': const Color(0xFF2196F3),
      'rating': 4.6,
      'products': 89,
    },
    {
      'name': 'Furniture Craft',
      'description': 'Handmade Wooden Items',
      'color': const Color(0xFF4CAF50),
      'rating': 4.9,
      'products': 203,
    },
    {
      'name': 'Design Studio',
      'description': 'Contemporary Designs',
      'color': const Color(0xFF9C27B0),
      'rating': 4.7,
      'products': 124,
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeOut,
    ));

    _fadeController.forward();
    _scaleController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _chatController.dispose();
    super.dispose();
  }

  // Chat functionality methods
  Future<void> _loadChatHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final chatData = prefs.getString('chat_history_${_selectedWorkshop}');
      if (chatData != null) {
        setState(() {
          _chatMessages = List<Map<String, dynamic>>.from(json.decode(chatData));
        });
      }
    } catch (e) {
      print('Error loading chat history: $e');
    }
  }

  Future<void> _saveChatHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('chat_history_${_selectedWorkshop}', json.encode(_chatMessages));
    } catch (e) {
      print('Error saving chat history: $e');
    }
  }

  void _sendMessage() async {
    if (_chatController.text.trim().isEmpty) return;

    final message = _chatController.text.trim();
    _chatController.clear();

    // Add user message
    setState(() {
      _chatMessages.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'text': message,
        'isUser': true,
        'timestamp': DateTime.now().toIso8601String(),
      });
    });

    // Save chat history
    await _saveChatHistory();

    // Simulate workshop response
    setState(() {
      _isTyping = true;
    });

    // Simulate typing delay
    await Future.delayed(const Duration(seconds: 2));

    // Add workshop response
    setState(() {
      _isTyping = false;
      _chatMessages.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'text': _generateWorkshopResponse(message),
        'isUser': false,
        'timestamp': DateTime.now().toIso8601String(),
      });
    });

    // Save chat history again
    await _saveChatHistory();
  }

  String _generateWorkshopResponse(String userMessage) {
    final responses = [
      "Thank you for your message! We've received your design requirements and will review them carefully.",
      "We appreciate your interest in our workshop. Our team will get back to you with a detailed proposal within 24 hours.",
      "Your design specifications look great! We can definitely work with these requirements. Let us prepare a custom quote for you.",
      "We've noted your preferences and will create a detailed design proposal. Our expert team will contact you soon.",
      "Thank you for choosing our workshop! We're excited to work on your project and will send you updates shortly.",
    ];
    
    return responses[DateTime.now().millisecond % responses.length];
  }

  void _selectWorkshop(String workshop) async {
    setState(() {
      _selectedWorkshop = workshop;
      _currentStep = 1;
    });
    _fadeController.reset();
    // Load chat history for the selected workshop
    await _loadChatHistory();
    _scaleController.reset();
    _fadeController.forward();
    _scaleController.forward();
  }

  void _openWorkshopChat(String workshop) async {
    setState(() {
      _selectedWorkshop = workshop;
      _currentStep = 4; // Go directly to chat step
    });
    // Load chat history for the selected workshop
    await _loadChatHistory();
    _fadeController.reset();
    _scaleController.reset();
    _fadeController.forward();
    _scaleController.forward();
  }

  void _showAIAgentHelp() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.auto_awesome, color: Color(0xFF4CAF50)),
              SizedBox(width: 8),
              Text('AI Agent Help'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Let our AI agent help you create a detailed description for your furniture design.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              const Text(
                'Choose a category to get started:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2C2C2C),
                ),
              ),
              const SizedBox(height: 12),
              _buildHelpCategory('Living Room', 'Sofas, chairs, coffee tables, TV stands'),
              _buildHelpCategory('Bedroom', 'Beds, dressers, nightstands, wardrobes'),
              _buildHelpCategory('Dining Room', 'Dining tables, chairs, sideboards, cabinets'),
              _buildHelpCategory('Office', 'Desks, office chairs, bookshelves, filing cabinets'),
              _buildHelpCategory('Outdoor', 'Patio furniture, garden chairs, outdoor tables'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _generateAIDescription();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4CAF50),
                foregroundColor: Colors.white,
              ),
              child: const Text('Generate Description'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHelpCategory(String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C2C2C),
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF666666),
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: Color(0xFF666666),
          ),
        ],
      ),
    );
  }

  void _generateAIDescription() {
    // Simulate AI generating a description
    final aiDescriptions = [
      "A modern minimalist sofa with clean lines, featuring a neutral fabric upholstery and wooden legs. Perfect for contemporary living rooms, it offers both comfort and style with its ergonomic design and premium materials.",
      "An elegant dining table crafted from solid oak wood with a natural finish. The table features a rectangular top with subtle grain patterns and sturdy tapered legs, designed to seat 6 people comfortably.",
      "A sleek office desk with a spacious work surface and built-in storage compartments. Made from high-quality materials, it includes cable management features and adjustable height options for optimal productivity.",
      "A cozy bedroom dresser with multiple drawers and a large mirror. The piece combines functionality with style, featuring soft-close drawers and a timeless design that complements any bedroom decor.",
      "A stylish outdoor patio set including a weather-resistant table and four matching chairs. Made from durable materials, it's perfect for outdoor dining and entertaining in any season.",
    ];
    
    final randomDescription = aiDescriptions[DateTime.now().millisecond % aiDescriptions.length];
    
    setState(() {
      _description = randomDescription;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('AI-generated description added!'),
        backgroundColor: Color(0xFF4CAF50),
      ),
    );
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _isProcessingImage = true;
        });
        
        // Simulate AI processing
        await Future.delayed(const Duration(seconds: 2));
        
        // Generate AI-improved description based on image
        final aiImprovedDescription = _generateImageBasedDescription();
        
        setState(() {
          _description = aiImprovedDescription;
          _isProcessingImage = false;
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Image uploaded! AI has improved your design description.'),
            backgroundColor: Color(0xFF9C27B0),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isProcessingImage = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error uploading image: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  String _generateImageBasedDescription() {
    final descriptions = [
      "Based on your uploaded image, I've enhanced your furniture design with modern materials and improved proportions. The design now features premium wood finishes, ergonomic considerations, and contemporary styling that will complement any interior space.",
      "Your uploaded design has been analyzed and improved by AI. The enhanced version includes better structural elements, refined aesthetics, and optimized dimensions for both functionality and visual appeal.",
      "AI has processed your image and created an improved design with enhanced materials, better proportions, and modern design elements. The result is a more refined and professional furniture piece.",
      "Your design has been upgraded with AI improvements including better material selection, improved ergonomics, and contemporary styling elements that enhance both form and function.",
      "Based on your image, AI has enhanced your furniture design with premium materials, refined details, and improved proportions for a more sophisticated and functional piece.",
    ];
    
    return descriptions[DateTime.now().millisecond % descriptions.length];
  }

  void _setInputMethod(String method) {
    setState(() {
      _inputMethod = method;
    });
  }

  void _generateProduct() {
    setState(() {
      _isGenerating = true;
      _currentStep = 2;
    });
    
    // Simulate AI generation
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _isGenerating = false;
      });
    });
  }

  void _sendToWorkshop() {
    setState(() {
      _currentStep = 3; // Go to success page first
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Design request sent to workshop successfully!'),
        backgroundColor: Color(0xFF2E7D32),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          _currentStep == 0 ? 'Select Workshop' : 
          _currentStep == 1 ? 'AI Designer' :
          _currentStep == 2 ? 'Preview Design' : 
          _currentStep == 3 ? 'Send Request' : 'AI Designer Chat',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2C2C2C),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (_currentStep == 4) {
              // Chat step - go to home page
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MainNavigationPage()),
              );
            } else if (_currentStep > 0) {
              setState(() {
                _currentStep--;
              });
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MainNavigationPage()),
              );
            }
          },
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xFF2C2C2C),
          ),
        ),
      ),
      body: AnimatedBuilder(
        animation: _fadeAnimation,
        builder: (context, child) {
          return FadeTransition(
            opacity: _fadeAnimation,
            child: _buildCurrentStep(),
          );
        },
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildWorkshopSelection();
      case 1:
        return _buildDescriptionStep();
      case 2:
        return _buildPreviewStep();
      case 3:
        return _buildSendStep();
      case 4:
        return _buildChatStep();
      default:
        return _buildWorkshopSelection();
    }
  }

  Widget _buildWorkshopSelection() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Choose a Workshop',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C2C2C),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Select a workshop that provides AI-designed products',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.builder(
              itemCount: _workshops.length,
              itemBuilder: (context, index) {
                final workshop = _workshops[index];
                return AnimatedBuilder(
                  animation: _scaleAnimation,
                  builder: (context, child) {
                    return ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(20),
                          leading: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              color: workshop['color'].withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.storefront,
                              color: workshop['color'],
                              size: 30,
                            ),
                          ),
                          title: Text(
                            workshop['name'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C2C2C),
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                workshop['description'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF666666),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    workshop['rating'].toString(),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2C2C2C),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Icon(
                                    Icons.inventory_2,
                                    color: Colors.grey,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${workshop['products']} products',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF666666),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Chat icon
                              Container(
                                decoration: const BoxDecoration(
                                  color: Color(0xFF2E7D32),
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () => _openWorkshopChat(workshop['name']),
                                  icon: const Icon(
                                    Icons.chat,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  padding: const EdgeInsets.all(8),
                                  constraints: const BoxConstraints(
                                    minWidth: 36,
                                    minHeight: 36,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              // Arrow icon
                              const Icon(
                                Icons.arrow_forward_ios,
                                color: Color(0xFF2E7D32),
                                size: 20,
                              ),
                            ],
                          ),
                          onTap: () => _selectWorkshop(workshop['name']),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionStep() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2E7D32)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.storefront,
                  color: const Color(0xFF2E7D32),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Selected: $_selectedWorkshop',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Describe Your Design',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C2C2C),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Choose how you want to describe your furniture design',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 24),
          
          // Input Method Selection
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildInputMethodCard(
                      'Text',
                      Icons.edit,
                      'text',
                      'Describe in words',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildInputMethodCard(
                      'Voice',
                      Icons.mic,
                      'voice',
                      'Record your idea',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildInputMethodCard(
                      'Camera',
                      Icons.camera_alt,
                      'camera',
                      'Take a photo',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildInputMethodCard(
                      'Image',
                      Icons.image,
                      'image',
                      'Upload & AI improve',
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Description Input
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _inputMethod == 'text' ? 'Describe your design:' :
                  _inputMethod == 'voice' ? 'Voice recording:' : 'Camera preview:',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C2C2C),
                  ),
                ),
                const SizedBox(height: 12),
                if (_inputMethod == 'text')
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        _description = value;
                      });
                    },
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'Describe your furniture design in detail...',
                      hintStyle: TextStyle(color: Color(0xFF999999)),
                      border: InputBorder.none,
                    ),
                  )
                else if (_inputMethod == 'voice')
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2E7D32).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.mic,
                            color: Color(0xFF2E7D32),
                            size: 32,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Tap to record your voice',
                            style: TextStyle(
                              color: Color(0xFF2E7D32),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_inputMethod == 'camera')
                  Container(
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2196F3).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt,
                            color: Color(0xFF2196F3),
                            size: 32,
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Tap to open camera',
                            style: TextStyle(
                              color: Color(0xFF2196F3),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (_inputMethod == 'image')
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFF9C27B0).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _selectedImage != null 
                            ? const Color(0xFF9C27B0) 
                            : const Color(0xFF9C27B0).withOpacity(0.3),
                          width: _selectedImage != null ? 2 : 1,
                        ),
                      ),
                      child: _isProcessingImage
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircularProgressIndicator(
                                  color: Color(0xFF9C27B0),
                                  strokeWidth: 2,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'AI is improving your design...',
                                  style: TextStyle(
                                    color: Color(0xFF9C27B0),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          )
                        : _selectedImage != null
                          ? Container(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: Image.file(
                                        _selectedImage!,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Tap to change image',
                                    style: TextStyle(
                                      color: Color(0xFF9C27B0),
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.image,
                                    color: Color(0xFF9C27B0),
                                    size: 32,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Tap to upload image',
                                    style: TextStyle(
                                      color: Color(0xFF9C27B0),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'AI will improve your design',
                                    style: TextStyle(
                                      color: Color(0xFF9C27B0),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // AI Agent Help Button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF4CAF50)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF4CAF50),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Need Help Describing?',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4CAF50),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Let our AI agent help you create a detailed description',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF666666),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: _showAIAgentHelp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  ),
                  icon: const Icon(Icons.help_outline, size: 18),
                  label: const Text('Get Help'),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Generate Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _generateProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Generate Design',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputMethodCard(String title, IconData icon, String method, String subtitle) {
    final isSelected = _inputMethod == method;
    return GestureDetector(
      onTap: () => _setInputMethod(method),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E7D32).withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF2E7D32) : const Color(0xFFE0E0E0),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFF2E7D32) : const Color(0xFF666666),
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isSelected ? const Color(0xFF2E7D32) : const Color(0xFF2C2C2C),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF666666),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AI Generated Design',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C2C2C),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Based on your description for $_selectedWorkshop',
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 24),
          
          Expanded(
            child: _isGenerating
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2E7D32)),
                        ),
                        SizedBox(height: 24),
                        Text(
                          'AI is generating your design...',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFF666666),
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E7D32).withOpacity(0.1),
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            ),
                            child: const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.chair,
                                    size: 120,
                                    color: Color(0xFF2E7D32),
                                  ),
                                  SizedBox(height: 16),
                                  Text(
                                    'Modern Chair Design',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2C2C2C),
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'AI Generated based on your description',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF666666),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Regenerating design...'),
                                            backgroundColor: Color(0xFF2E7D32),
                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.refresh),
                                      label: const Text('Regenerate'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.grey.shade100,
                                        foregroundColor: const Color(0xFF2C2C2C),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: ElevatedButton.icon(
                                      onPressed: () {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('Opening editor...'),
                                            backgroundColor: Color(0xFF2E7D32),
                                          ),
                                        );
                                      },
                                      icon: const Icon(Icons.edit),
                                      label: const Text('Edit'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF2196F3),
                                        foregroundColor: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: _sendToWorkshop,
                                  icon: const Icon(Icons.send),
                                  label: const Text('Send to Workshop'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2E7D32),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildSendStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 60,
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Request Sent Successfully!',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2C2C2C),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Your design request has been sent to $_selectedWorkshop. They will review it and get back to you soon.',
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF666666),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D32).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF2E7D32)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.chat,
                  color: Color(0xFF2E7D32),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Want to discuss your design?',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E7D32),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'You can now chat with $_selectedWorkshop to discuss your design requirements and get personalized recommendations.',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF666666),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Chat Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _currentStep = 4; // Go to chat step
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.chat, size: 20),
              label: Text(
                'Chat with $_selectedWorkshop',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Back to Home Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const MainNavigationPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                foregroundColor: const Color(0xFF2C2C2C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Back to Home',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatStep() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              // Back icon to AI Designer page
              IconButton(
                onPressed: () {
                  setState(() {
                    _currentStep = 0; // Go back to AI Designer page (workshop selection)
                  });
                },
                icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2C2C2C)),
              ),
              Expanded(
                child: Text(
                  'Chat with $_selectedWorkshop', // Workshop name at top
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C2C2C),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Chat messages
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  // Messages list
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16.0),
                      itemCount: _chatMessages.length + (_isTyping ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == _chatMessages.length && _isTyping) {
                          return _buildTypingIndicator();
                        }
                        
                        final message = _chatMessages[index];
                        return _buildMessageBubble(message);
                      },
                    ),
                  ),
                  
                  // Message input
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
                      border: Border(top: BorderSide(color: Colors.grey.shade200)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _chatController,
                            decoration: const InputDecoration(
                              hintText: 'Type your message...',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(24)),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Color(0xFFF5F5F5),
                              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          decoration: const BoxDecoration(
                            color: Color(0xFF2E7D32),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            onPressed: _sendMessage,
                            icon: const Icon(Icons.send, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final isUser = message['isUser'] as bool;
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFF2E7D32),
              child: Text(
                _selectedWorkshop.isNotEmpty ? _selectedWorkshop[0] : 'W',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? const Color(0xFF2E7D32) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Text(
                message['text'],
                style: TextStyle(
                  color: isUser ? Colors.white : const Color(0xFF2C2C2C),
                  fontSize: 14,
                ),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade300,
              child: const Icon(Icons.person, color: Colors.white, size: 16),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: const Color(0xFF2E7D32),
            child: Text(
              _selectedWorkshop.isNotEmpty ? _selectedWorkshop[0] : 'W',
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.grey.shade400),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Typing...',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 14,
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
