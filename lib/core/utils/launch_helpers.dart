import 'package:url_launcher/url_launcher.dart';
import '../../providers/resume_provider.dart';

/// Shared URL and resume launching helpers for Phase 2+ sections.
abstract final class LaunchHelpers {
  static Future<void> openResume(ResumeProvider resumeProvider) async {
    final rawUrl = resumeProvider.isUsingBundledFallback
        ? 'assets/${resumeProvider.activeResume.downloadUrl}'
        : resumeProvider.activeResume.downloadUrl;
    final uri = Uri.base.resolve(rawUrl);
    await launchUrl(uri, webOnlyWindowName: '_blank');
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
