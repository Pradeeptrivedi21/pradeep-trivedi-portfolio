import '../core/constants/portfolio_asset_urls.dart';

/// Metadata for Pradeep Trivedi's active resume PDF hosted on Google Drive.
class ResumeMetadataModel {
  const ResumeMetadataModel({
    required this.fileName,
    required this.downloadUrl,
  });

  final String fileName;
  final String downloadUrl;

  static const String defaultFileName = 'Pradeep_Trivedi_Resume.pdf';

  factory ResumeMetadataModel.googleDriveDefault() => const ResumeMetadataModel(
        fileName: defaultFileName,
        downloadUrl: PortfolioAssetUrls.resumePdfViewUrl,
      );
}
