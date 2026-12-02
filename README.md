# pradeep_portfolio

Flutter Web portfolio for **Pradeep Trivedi — Senior Flutter Developer (Android, iOS & Web Applications)**.

## Running Locally (No Firebase Required)

The app runs out of the box with `kFirebaseConfigured = false` in `lib/core/constants/firebase_config.dart`, falling back to the bundled `assets/resume/Pradeep_Trivedi_Resume.pdf` and no-op auth services:

```bash
flutter pub get
flutter run -d chrome
```

## Firebase Setup

1. **Create a Firebase project** in the [Firebase Console](https://console.firebase.google.com/) and enable **Firestore Database**, **Firebase Storage**, **Firebase Authentication**, and **Firebase Hosting**.
2. **Enable Email/Password sign-in** in **Authentication → Sign-in method**.
3. **Disable new user sign-up** in **Authentication → Settings → User actions** (uncheck *Enable create (sign-up)* so visitors cannot self-register).
4. **Create your one admin user** in **Authentication → Users → Add user** using your admin email and password.
5. **Configure FlutterFire** and update `.firebaserc` with your real Firebase project ID:
   ```bash
   flutterfire configure --platforms=web
   ```
   Then set `const bool kFirebaseConfigured = true;` in `lib/core/constants/firebase_config.dart` and pass `DefaultFirebaseOptions.currentPlatform` to `Firebase.initializeApp(...)` in `lib/main.dart`.
6. **Deploy Firestore and Storage security rules**:
   ```bash
   firebase deploy --only firestore:rules,storage
   ```
7. **Grant the `{ admin: true }` custom claim** to your admin user (download a service-account JSON from **Project Settings → Service accounts**; never commit it):
   ```bash
   npm install --prefix tool firebase-admin
   FIREBASE_SERVICE_ACCOUNT_PATH=/path/to/service-account.json node tool/set_admin_claim.js your-admin@email.com
   ```
8. **Build and deploy Hosting**:
   ```bash
   flutter build web
   firebase deploy --only hosting
   ```
# pradeep-trivedi-portfolio
