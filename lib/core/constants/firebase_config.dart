/// Firebase configuration flag and Firestore/Storage path constants.
/// Set [kFirebaseConfigured] to true once `firebase_options.dart` is generated
/// via `flutterfire configure`.
const bool kFirebaseConfigured = false;

abstract final class FirebaseConfig {
  static const String resumeCollection = 'config';
  static const String resumeDocument = 'resume';
  static const String resumeStoragePath = 'resumes/pradeep_trivedi_resume.pdf';
  static const int maxResumeBytes = 10 * 1024 * 1024; // 10 MB
}
