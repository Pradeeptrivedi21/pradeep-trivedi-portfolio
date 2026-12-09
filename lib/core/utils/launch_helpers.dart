import 'package:url_launcher/url_launcher.dart';
import '../../providers/resume_provider.dart';

/// Shared URL and resume launching helpers.
abstract final class LaunchHelpers {
  static Future<void> openResume(ResumeProvider resumeProvider) async {
    final uri = Uri.tryParse(resumeProvider.activeResume.downloadUrl);
    if (uri == null) return;
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
  }

  static Future<void> openExternalUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
  }

  static Future<void> openMailTo(String email) async {
    final uri = Uri(scheme: 'mailto', path: email);
    await launchUrl(uri);
  }

  static Future<void> openTel(String phone) async {
    final sanitized = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: sanitized);
    await launchUrl(uri);
  }
}
