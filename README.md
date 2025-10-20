# CraftMind AI - Mobile Application

A Flutter mobile application for AI-powered furniture design and workshop management, built with Firebase backend and n8n workflow integration.

## Features

### Client App
- **Browse Workshops**: Discover furniture workshops with ratings, specialties, and contact information
- **AI Design Assistant**: Chatbot powered by AI for furniture design consultation
- **Design Input**: Multiple input methods (text, voice, image) for describing furniture designs
- **AI-Generated Results**: Realistic furniture images generated using Stable Diffusion
- **Interactive Editing**: Modify and regenerate designs based on feedback
- **Workshop Communication**: In-app messaging with workshop owners
- **Digital Contracts**: Secure contract approval system for both clients and workshops

### Admin/Workshop Owner
- **Workshop Management**: Register and manage workshop profiles
- **Furniture Catalog**: Add furniture items with images and descriptions
- **Request Approval**: Review and approve/reject client design requests
- **Client Communication**: Chat with clients through in-app messaging
- **Analytics Dashboard**: View statistics and performance metrics

## Technology Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Firebase (Authentication, Firestore, Storage)
- **AI Integration**: n8n workflows with Stable Diffusion
- **State Management**: Riverpod
- **Navigation**: GoRouter
- **UI Components**: Material Design 3

## Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code
- Firebase project setup
- n8n instance for AI workflows

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd craft-mind-ai
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication, Firestore, and Storage
   - Download `google-services.json` for Android and `GoogleService-Info.plist` for iOS
   - Place them in the respective platform directories

4. **Configure Firebase**
   - Update `lib/firebase_options.dart` with your Firebase configuration
   - Set up Firestore security rules
   - Configure Storage rules

5. **n8n Integration**
   - Set up n8n instance
   - Create workflows for AI processing
   - Update webhook URLs in `lib/core/services/ai_service.dart`

6. **Run the application**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── core/
│   ├── models/           # Data models
│   ├── providers/        # State management
│   ├── services/         # Business logic
│   ├── theme/           # App theming
│   └── router/          # Navigation
├── features/
│   ├── auth/            # Authentication
│   ├── client/          # Client app features
│   └── admin/           # Admin features
└── main.dart           # App entry point
```

## Key Features Implementation

### AI Integration
- Text-to-image generation using Stable Diffusion
- Voice-to-text processing for design descriptions
- Image analysis and furniture recognition
- Design modification and regeneration

### Real-time Communication
- WebSocket-based chat system
- Push notifications for new messages
- Real-time updates for design requests

### Digital Contracts
- PDF generation for contracts
- Digital signature integration
- Approval workflow management
- Contract storage and retrieval

## Firebase Collections

- `users` - User profiles and authentication data
- `workshops` - Workshop information and settings
- `furniture_items` - Furniture catalog items
- `design_requests` - Client design requests
- `contracts` - Digital contracts and approvals
- `chat_messages` - Real-time messaging data

## API Integration

### n8n Workflows
1. **Design Processing**: Process client inputs and generate furniture designs
2. **Image Generation**: Stable Diffusion integration for realistic furniture images
3. **Chatbot Processing**: NLP for design consultation
4. **Notification System**: Automated notifications for workshops and clients

## Deployment

### Android
1. Generate signed APK
2. Upload to Google Play Store
3. Configure Firebase for production

### iOS
1. Build for iOS
2. Upload to App Store Connect
3. Configure Firebase for production

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please contact the development team or create an issue in the repository.

## Roadmap

- [ ] Advanced AI features (3D modeling, AR preview)
- [ ] Payment integration
- [ ] Multi-language support
- [ ] Offline mode
- [ ] Advanced analytics
- [ ] Social features and reviews







