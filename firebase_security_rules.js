// Firebase Security Rules for Craft AI Mind
// Copy these rules to your Firestore Security Rules

rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users collection - users can only access their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Designs collection - users can read/write their own designs
    match /designs/{designId} {
      allow read, write: if request.auth != null && 
        (resource.data.userId == request.auth.uid || 
         request.auth.uid == resource.data.workshopId);
      allow create: if request.auth != null && 
        request.auth.uid == request.resource.data.userId;
    }
    
    // Chat messages - users can read/write messages for their designs
    match /chatMessages/{messageId} {
      allow read, write: if request.auth != null && 
        (resource.data.userId == request.auth.uid || 
         resource.data.workshopId == request.auth.uid);
      allow create: if request.auth != null && 
        (request.resource.data.userId == request.auth.uid || 
         request.resource.data.workshopId == request.auth.uid);
    }
    
    // Workshops collection - public read, admin write
    match /workshops/{workshopId} {
      allow read: if true; // Public read access
      allow write: if request.auth != null && 
        request.auth.uid == resource.data.ownerId;
      allow create: if request.auth != null && 
        request.auth.uid == request.resource.data.ownerId;
    }
    
    // Contracts collection - users can read their own contracts
    match /contracts/{contractId} {
      allow read: if request.auth != null && 
        (resource.data.userId == request.auth.uid || 
         resource.data.workshopId == request.auth.uid);
      allow write: if request.auth != null && 
        (resource.data.userId == request.auth.uid || 
         resource.data.workshopId == request.auth.uid);
      allow create: if request.auth != null && 
        (request.resource.data.userId == request.auth.uid || 
         request.resource.data.workshopId == request.auth.uid);
    }
    
    // Shipping orders - users can read/write their own orders
    match /shippingOrders/{orderId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
    }
    
    // Products collection - public read, admin write
    match /products/{productId} {
      allow read: if true; // Public read access
      allow write: if request.auth != null && 
        request.auth.uid == resource.data.workshopId;
      allow create: if request.auth != null && 
        request.resource.data.workshopId == request.auth.uid;
    }
    
    // Favorites collection - users can read/write their own favorites
    match /favorites/{favoriteId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
      allow create: if request.auth != null && 
        request.resource.data.userId == request.auth.uid;
    }
    
    // Admin collection - only admin users can access
    match /admin/{adminId} {
      allow read, write: if request.auth != null && 
        request.auth.uid == resource.data.adminId;
      allow create: if request.auth != null && 
        request.resource.data.adminId == request.auth.uid;
    }
    
    // Default deny rule
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
