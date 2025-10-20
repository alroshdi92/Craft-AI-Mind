# n8n Integration Guide for Craft AI Mind

This guide explains how to integrate the Craft AI Mind Flutter app with n8n workflows for AI design generation, chat automation, and contract management.

## Prerequisites

1. **n8n Instance**: Access to your n8n instance at `https://n8n.ca-oman.net`
2. **API Keys**: Stability AI and OpenAI API keys
3. **Firebase Project**: Configured Firebase project for data storage

## Step 1: Import n8n Workflow

1. **Import Workflow**:
   - Go to your n8n instance
   - Import the `craftmind_n8n_workflow.json` file
   - Activate the workflow

2. **Configure Webhooks**:
   - Copy the webhook URLs for each endpoint
   - Update the URLs in `lib/services/n8n_service.dart`

3. **Set Environment Variables**:
   - Add these to your n8n environment:
   ```
   STABILITY_API_KEY=YOUR_STABILITY_API_KEY_HERE
   OPENAI_API_KEY=YOUR_OPENAI_API_KEY_HERE
   FIREBASE_PROJECT_ID=craftmind-ai-furniture
   FIREBASE_WEB_API_KEY=YOUR_FIREBASE_WEB_API_KEY_HERE
   ```

### **Step 2: Update Flutter App Integration**

1. **Update n8n Service URLs**:
   ```dart
   // In lib/services/n8n_service.dart
   // Replace these with your actual webhook URLs from the workflow
   static const String authWebhookUrl = 'YOUR_AUTH_WEBHOOK_URL';
   static const String aiDesignWebhookUrl = 'YOUR_AI_DESIGN_WEBHOOK_URL';
   static const String chatWebhookUrl = 'YOUR_CHAT_WEBHOOK_URL';
   static const String contractWebhookUrl = 'YOUR_CONTRACT_WEBHOOK_URL';
   static const String shippingWebhookUrl = 'YOUR_SHIPPING_WEBHOOK_URL';
   ```

2. **Test Integration**:
   ```bash
   flutter pub get
   flutter run -d chrome -t lib/main_simple.dart
   ```

## Workflow Features

### Authentication Flow
- User sign-up/sign-in via Firebase Auth
- Store user data in Firestore
- Generate authentication tokens

### AI Design Generation
- Process user design descriptions (text/voice/image)
- Generate furniture designs using Stability AI
- Allow modifications and regeneration
- Store design history

### Chat System
- Real-time chat between users and workshops
- AI-powered design suggestions
- Automated responses using OpenAI
- Chat history persistence

### Contract Management
- Generate contracts based on design approval
- PDF generation and email delivery
- Workshop measurement integration
- Order tracking system

## API Endpoints

### Authentication Webhook
- **URL**: `https://n8n.ca-oman.net/webhook/auth`
- **Method**: POST
- **Purpose**: Handle user registration and login

### AI Design Webhook
- **URL**: `https://n8n.ca-oman.net/webhook/ai-design`
- **Method**: POST
- **Purpose**: Process design requests and generate AI images

### Chat Webhook
- **URL**: `https://n8n.ca-oman.net/webhook/chat`
- **Method**: POST
- **Purpose**: Handle chat messages and AI responses

### Contract Webhook
- **URL**: `https://n8n.ca-oman.net/webhook/contract`
- **Method**: POST
- **Purpose**: Generate and manage contracts

### Shipping Webhook
- **URL**: `https://n8n.ca-oman.net/webhook/shipping`
- **Method**: POST
- **Purpose**: Handle shipping requests and order management

## Data Flow

1. **User Input** → Flutter App
2. **API Call** → n8n Webhook
3. **Processing** → AI Services (Stability AI, OpenAI)
4. **Storage** → Firebase Firestore
5. **Response** → Flutter App
6. **Notification** → Email (Gmail)

## Security Considerations

- All API keys stored as environment variables in n8n
- Firebase security rules configured for data access
- HTTPS endpoints for all webhook communications
- User authentication required for all operations

## Troubleshooting

### Common Issues

1. **Webhook Not Responding**:
   - Check n8n workflow activation status
   - Verify webhook URLs in Flutter app
   - Check n8n logs for errors

2. **API Key Errors**:
   - Verify environment variables in n8n
   - Check API key validity
   - Ensure proper permissions

3. **Firebase Connection Issues**:
   - Verify Firebase project configuration
   - Check Firestore security rules
   - Ensure proper authentication setup

### Debug Steps

1. Check n8n workflow execution logs
2. Verify Flutter app network requests
3. Test individual webhook endpoints
4. Validate Firebase data storage

## Support

For technical support or questions about this integration:
- Check n8n documentation
- Review Firebase documentation
- Contact development team

---

**Note**: Replace all placeholder values (YOUR_*_HERE) with your actual configuration values before deployment.
