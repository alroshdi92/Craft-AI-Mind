# Craft AI Mind - Complete Setup Guide

## 🚀 Firebase + n8n + Stability AI Integration

### **Step 1: Firebase Setup**

1. **Create Firebase Project:**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Create new project: `craftmind-ai-furniture`
   - Enable Authentication, Firestore, and Storage

2. **Configure Authentication:**
   - Enable Email/Password authentication
   - Add your domain to authorized domains

3. **Setup Firestore Database:**
   - Create database in production mode
   - Add security rules (see firebase_security_rules.js)

4. **Get Firebase Configuration:**
   - Project Settings → General → Your apps
   - Copy Web API Key and Project ID
   - Update `lib/firebase_options.dart` with your actual values

### **Step 2: n8n Workflow Setup**

1. **Import Workflow:**
   - Open n8n at `https://n8n.ca-oman.net`
   - Go to Workflows → Import from File
   - Upload `craftmind_n8n_workflow.json`

2. **Configure Environment Variables:**
   - Go to Settings → Environment Variables
   - Add all variables from `n8n_environment_variables.env`
   - Update API keys with your actual values

3. **Activate Webhooks:**
   - Save and activate the workflow
   - Copy webhook URLs for Flutter app integration

### **Step 3: API Keys Setup**

1. **Stability AI:**
   - Sign up at [Stability AI](https://platform.stability.ai/)
   - Generate API key
   - Add to n8n environment variables

2. **OpenAI:**
   - Get API key from [OpenAI Platform](https://platform.openai.com/)
   - Add to n8n environment variables

3. **Gmail (Optional):**
   - Enable 2-factor authentication
   - Generate app password
   - Add to n8n environment variables

### **Step 4: Flutter App Integration**

1. **Update Firebase Configuration:**
   ```bash
   flutter pub get
   ```

2. **Test Firebase Connection:**
   ```bash
   flutter run -d chrome -t lib/main_simple.dart
   ```

3. **Update n8n Service URLs:**
   - Edit `lib/services/n8n_service.dart`
   - Replace webhook URLs with your actual n8n URLs

### **Step 5: Testing the Complete Flow**

1. **Authentication Flow:**
   - Sign up/Sign in through Flutter app
   - Check Firebase Authentication console
   - Verify user data in Firestore

2. **AI Design Flow:**
   - Create AI design in Flutter app
   - Check n8n workflow execution
   - Verify Stability AI image generation
   - Check design saved in Firestore

3. **Chat Flow:**
   - Send chat message in Flutter app
   - Check OpenAI response in n8n
   - Verify chat history in Firestore

4. **Contract Flow:**
   - Generate contract in Flutter app
   - Check PDF generation in n8n
   - Verify email sent to user
   - Check contract saved in Firestore

### **Step 6: Production Deployment**

1. **Firebase Security Rules:**
   ```javascript
   // Copy rules from firebase_security_rules.js
   ```

2. **n8n Production Setup:**
   - Configure production webhook URLs
   - Set up monitoring and logging
   - Configure backup and recovery

3. **Flutter App Deployment:**
   - Build for production
   - Deploy to app stores
   - Configure production Firebase project

### **🔧 Troubleshooting**

**Common Issues:**

1. **Firebase Connection Failed:**
   - Check internet connection
   - Verify Firebase configuration
   - Check console for error messages

2. **n8n Webhook Not Working:**
   - Verify webhook URLs are correct
   - Check n8n workflow is active
   - Test webhook manually

3. **AI Generation Failed:**
   - Check Stability AI API key
   - Verify API quota and limits
   - Check n8n workflow logs

4. **Email Not Sending:**
   - Verify Gmail app password
   - Check email service configuration
   - Test email sending manually

### **📱 App Features**

✅ **Authentication:** Firebase Auth with email/password
✅ **AI Design:** Stability AI image generation
✅ **Chat:** OpenAI-powered chat with workshops
✅ **Contracts:** PDF generation and email delivery
✅ **Shipping:** Order management and tracking
✅ **Database:** Firestore for all data storage
✅ **Real-time:** Live updates and notifications

### **🎯 Next Steps**

1. Test all features thoroughly
2. Add error handling and validation
3. Implement push notifications
4. Add analytics and monitoring
5. Deploy to production

---

**Need Help?** Check the troubleshooting section or contact support.
