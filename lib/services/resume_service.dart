import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../core/constants/firebase_config.dart';
import '../models/resume_metadata_model.dart';

/// Contract for reading and updating resume PDF metadata and binary content.
abstract class ResumeService {
  Future<ResumeMetadataModel> fetchActiveResume();

  Future<ResumeMetadataModel> uploadResume({
    required Uint8List bytes,
    required String fileName,
    required String updatedBy,
  });
}

/// Firebase-backed implementation using Cloud Firestore and Firebase Storage.
class FirebaseResumeService implements ResumeService {
  FirebaseResumeService({
    FirebaseFirestore? firestore,
    FirebaseStorage? storage,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  @override
  Future<ResumeMetadataModel> fetchActiveResume() async {
    try {
      final doc = await _firestore
          .collection(FirebaseConfig.resumeCollection)
          .doc(FirebaseConfig.resumeDocument)
          .get();
      if (!doc.exists) {
        return ResumeMetadataModel.bundledFallback();
      }
      return ResumeMetadataModel.tryParse(doc.data()) ??
          ResumeMetadataModel.bundledFallback();
    } catch (_) {
      return ResumeMetadataModel.bundledFallback();
    }
  }

  @override
  Future<ResumeMetadataModel> uploadResume({
    required Uint8List bytes,
    required String fileName,
    required String updatedBy,
  }) async {
    final storageRef = _storage.ref().child(FirebaseConfig.resumeStoragePath);
    await storageRef.putData(
      bytes,
      SettableMetadata(contentType: 'application/pdf'),
    );
    final downloadUrl = await storageRef.getDownloadURL();
    final now = DateTime.now();

    final metadata = ResumeMetadataModel(
      fileName: fileName,
      downloadUrl: downloadUrl,
      updatedAt: now,
      isBundledFallback: false,
      updatedBy: updatedBy,
    );

    await _firestore
        .collection(FirebaseConfig.resumeCollection)
        .doc(FirebaseConfig.resumeDocument)
        .set({
      'fileName': metadata.fileName,
      'downloadUrl': metadata.downloadUrl,
      'storagePath': FirebaseConfig.resumeStoragePath,
      'updatedAt': FieldValue.serverTimestamp(),
      'updatedBy': updatedBy,
    });

    return metadata;
  }
}

/// Safe local fallback used when Firebase is not yet configured.
class FallbackResumeService implements ResumeService {
  @override
  Future<ResumeMetadataModel> fetchActiveResume() async {
    return ResumeMetadataModel.bundledFallback();
  }

  @override
  Future<ResumeMetadataModel> uploadResume({
    required Uint8List bytes,
    required String fileName,
    required String updatedBy,
  }) async {
    throw StateError(
      'Firebase is not configured yet. Link a Firebase project to enable remote resume updates.',
    );
  }
}
