import 'package:flutter/foundation.dart';
import '../models/resume_metadata_model.dart';

/// Provides active Google Drive resume metadata for download/view actions.
class ResumeProvider extends ChangeNotifier {
  final ResumeMetadataModel _activeResume =
      ResumeMetadataModel.googleDriveDefault();

  ResumeMetadataModel get activeResume => _activeResume;
  bool get isLoading => false;
}
