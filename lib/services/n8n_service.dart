import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class N8nService {
  // Your specific n8n workflow URL
  static const String workflowUrl = 'https://n8n.ca-oman.net/workflow/7FbHODlnMvMUcI0L';
  
  // Generic webhook endpoints (update these based on your workflow)
  static const String baseUrl = 'https://n8n.ca-oman.net/api/v1/workflows';
  
  // n8n Webhook URLs (replace with your actual webhook URLs from the workflow)
  static const String authWebhookUrl = 'https://n8n.ca-oman.net/webhook/auth';
  static const String aiDesignWebhookUrl = 'https://n8n.ca-oman.net/webhook/ai-design';
  static const String chatWebhookUrl = 'https://n8n.ca-oman.net/webhook/chat';
  static const String contractWebhookUrl = 'https://n8n.ca-oman.net/webhook/contract';
  static const String shippingWebhookUrl = 'https://n8n.ca-oman.net/webhook/shipping';

  // Authentication
  static Future<Map<String, dynamic>> authenticateUser({
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(authWebhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'action': fullName != null ? 'signup' : 'signin',
          'email': email,
          'password': password,
          if (fullName != null) 'fullName': fullName,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Authentication failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Authentication error: $e');
    }
  }

  // AI Design Generation
  static Future<Map<String, dynamic>> generateAIDesign({
    required String description,
    required String workshopId,
    required String userId,
    String? imageBase64,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(aiDesignWebhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'description': description,
          'workshopId': workshopId,
          'userId': userId,
          if (imageBase64 != null) 'image': imageBase64,
          'timestamp': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('AI Design generation failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('AI Design error: $e');
    }
  }

  // Chat with Workshop
  static Future<Map<String, dynamic>> sendChatMessage({
    required String message,
    required String workshopId,
    required String userId,
    required String designId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(chatWebhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'message': message,
          'workshopId': workshopId,
          'userId': userId,
          'designId': designId,
          'timestamp': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Chat message failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Chat error: $e');
    }
  }

  // Generate Contract
  static Future<Map<String, dynamic>> generateContract({
    required String designId,
    required String workshopId,
    required String userId,
    required Map<String, dynamic> measurements,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(contractWebhookUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'designId': designId,
          'workshopId': workshopId,
          'userId': userId,
          'measurements': measurements,
          'timestamp': DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Contract generation failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Contract error: $e');
    }
  }

  // Convert image file to base64
  static Future<String> imageToBase64(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    return base64Encode(bytes);
  }

  // Upload image to Firebase Storage via n8n
  static Future<String> uploadImage(File imageFile) async {
    try {
      final base64Image = await imageToBase64(imageFile);
      
      final response = await http.post(
        Uri.parse('https://n8n.ca-oman.net/webhook/upload-image'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'image': base64Image,
          'filename': 'design_${DateTime.now().millisecondsSinceEpoch}.jpg',
        }),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        return result['imageUrl'] ?? '';
      } else {
        throw Exception('Image upload failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Image upload error: $e');
    }
  }
}
