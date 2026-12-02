/// Metadata for the currently active resume PDF stored in Firebase or bundled locally.
class ResumeMetadataModel {
  const ResumeMetadataModel({
    required this.fileName,
    required this.downloadUrl,
    required this.updatedAt,
    this.isBundledFallback = false,
    this.updatedBy,
  });

  final String fileName;
  final String downloadUrl;
  final DateTime updatedAt;
  final bool isBundledFallback;
  final String? updatedBy;

  static const String bundledAssetPath = 'assets/resume/Pradeep_Trivedi_Resume.pdf';
  static const String defaultFileName = 'Pradeep_Trivedi_Resume.pdf';

  factory ResumeMetadataModel.bundledFallback() => ResumeMetadataModel(
        fileName: defaultFileName,
        downloadUrl: bundledAssetPath,
        updatedAt: DateTime(2026),
        isBundledFallback: true,
      );

  /// Safely parses a Firestore map into [ResumeMetadataModel], returning null if invalid.
  static ResumeMetadataModel? tryParse(Map<String, dynamic>? data) {
    if (data == null) return null;

    final rawUrl = data['downloadUrl'];
    final rawName = data['fileName'];
    if (rawUrl is! String || rawUrl.trim().isEmpty) return null;

    final fileName =
        (rawName is String && rawName.trim().isNotEmpty) ? rawName.trim() : defaultFileName;

    DateTime parsedDate = DateTime.now();
    final rawUpdated = data['updatedAt'];
    if (rawUpdated is DateTime) {
      parsedDate = rawUpdated;
    } else if (rawUpdated is String) {
      parsedDate = DateTime.tryParse(rawUpdated) ?? parsedDate;
    } else if (rawUpdated is int) {
      parsedDate = DateTime.fromMillisecondsSinceEpoch(rawUpdated);
    } else if (rawUpdated != null) {
      // Supports Firestore Timestamp objects via dynamic toDate() without coupling model to cloud_firestore.
      try {
        final dynamic dynamicDate = (rawUpdated as dynamic).toDate();
        if (dynamicDate is DateTime) parsedDate = dynamicDate;
      } catch (_) {
        // Ignore unparseable timestamp and keep default.
      }
    }

    final rawUpdatedBy = data['updatedBy'];
    return ResumeMetadataModel(
      fileName: fileName,
      downloadUrl: rawUrl.trim(),
      updatedAt: parsedDate,
      isBundledFallback: false,
      updatedBy: rawUpdatedBy is String ? rawUpdatedBy : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'fileName': fileName,
        'downloadUrl': downloadUrl,
        'updatedAt': updatedAt.toIso8601String(),
        if (updatedBy != null) 'updatedBy': updatedBy,
      };
}
