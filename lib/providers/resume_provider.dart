import 'package:flutter/foundation.dart';
import '../core/constants/firebase_config.dart';
import '../models/resume_metadata_model.dart';
import '../services/resume_service.dart';

/// Manages active resume metadata, bundled fallback, and validated PDF uploads.
class ResumeProvider extends ChangeNotifier {
  ResumeProvider({required ResumeService resumeService})
      : _resumeService = resumeService;

  final ResumeService _resumeService;

  ResumeMetadataModel _activeResume = ResumeMetadataModel.bundledFallback();
  bool _isLoading = false;
  bool _isUploading = false;
  String? _errorMessage;

  ResumeMetadataModel get activeResume => _activeResume;
  bool get isLoading => _isLoading;
  bool get isUploading => _isUploading;
  String? get errorMessage => _errorMessage;
  bool get isUsingBundledFallback => _activeResume.isBundledFallback;

  /// Validates that [fileName] is a PDF and [bytes] is non-empty and <= 10 MB.
  /// Returns null when valid, or a user-friendly validation message when invalid.
  String? validatePdfUpload({
    required Uint8List bytes,
    required String fileName,
  }) {
    final normalizedName = fileName.trim().toLowerCase();
    if (!normalizedName.endsWith('.pdf')) {
      return 'Only PDF files (.pdf) are allowed.';
    }
    if (bytes.isEmpty) {
      return 'The selected PDF file is empty.';
    }
    if (bytes.length > FirebaseConfig.maxResumeBytes) {
      return 'Resume PDF must be 10 MB or smaller.';
    }
    return null;
  }

  Future<void> loadActiveResume() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _activeResume = await _resumeService.fetchActiveResume();
    } catch (_) {
      _activeResume = ResumeMetadataModel.bundledFallback();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> uploadResume({
    required Uint8List bytes,
    required String fileName,
    required String updatedBy,
  }) async {
    final validationError = validatePdfUpload(bytes: bytes, fileName: fileName);
    if (validationError != null) {
      _errorMessage = validationError;
      notifyListeners();
      return false;
    }

    _isUploading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _activeResume = await _resumeService.uploadResume(
        bytes: bytes,
        fileName: fileName.trim(),
        updatedBy: updatedBy,
      );
      return true;
    } catch (error) {
      _errorMessage = error.toString();
      return false;
    } finally {
      _isUploading = false;
      notifyListeners();
    }
  }

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }
}
