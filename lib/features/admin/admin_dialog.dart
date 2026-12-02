import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_breakpoints.dart';
import '../../core/constants/firebase_config.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/primary_button.dart';
import '../../providers/admin_auth_provider.dart';
import '../../providers/resume_provider.dart';

typedef PdfPickResult = ({Uint8List bytes, String fileName});
typedef PdfPickerFn = Future<PdfPickResult?> Function();

/// Admin authentication and resume PDF management dialog.
/// Gated strictly on [AdminAuthProvider.isAdmin] (custom claim), never email.
class AdminDialog extends StatefulWidget {
  const AdminDialog({
    super.key,
    this.pickPdfOverride,
  });

  final PdfPickerFn? pickPdfOverride;

  static Future<void> show(
    BuildContext context, {
    PdfPickerFn? pickPdfOverride,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.75),
      builder: (_) => AdminDialog(pickPdfOverride: pickPdfOverride),
    );
  }

  @override
  State<AdminDialog> createState() => _AdminDialogState();
}

class _AdminDialogState extends State<AdminDialog> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _successMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn(AdminAuthProvider auth) async {
    setState(() => _successMessage = null);
    await auth.signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );
  }

  Future<void> _handlePickAndUpload(
    AdminAuthProvider auth,
    ResumeProvider resume,
  ) async {
    setState(() => _successMessage = null);
    resume.clearError();

    final picked = widget.pickPdfOverride != null
        ? await widget.pickPdfOverride!()
        : await _defaultPickPdf();

    if (picked == null || !mounted) return;

    final ok = await resume.uploadResume(
      bytes: picked.bytes,
      fileName: picked.fileName,
      updatedBy: auth.currentUser?.email ?? 'admin',
    );
    if (!mounted) return;

    if (ok) {
      setState(() {
        _successMessage = 'Updated active resume to ${picked.fileName}.';
      });
    }
  }

  Future<PdfPickResult?> _defaultPickPdf() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['pdf'],
      withData: true,
    );
    if (result == null || result.files.isEmpty) return null;
    final file = result.files.first;
    final bytes = file.bytes;
    if (bytes == null) return null;
    return (bytes: bytes, fileName: file.name);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final auth = context.watch<AdminAuthProvider>();
    final resume = context.watch<ResumeProvider>();

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.escape): () =>
            Navigator.of(context).pop(),
      },
      child: Dialog(
        backgroundColor: AppColors.cardBackground,
        insetPadding: isMobile
            ? EdgeInsets.zero
            : const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(isMobile ? 0 : 20),
          side: isMobile
              ? BorderSide.none
              : const BorderSide(color: AppColors.borderHover),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile ? double.infinity : 520,
          ),
          child: Column(
            mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
            children: [
              _AdminHeader(onClose: () => Navigator.of(context).pop()),
              const Divider(color: AppColors.border, height: 1),
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(isMobile ? 20 : 24),
                  child: _buildBody(auth, resume),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(AdminAuthProvider auth, ResumeProvider resume) {
    if (!auth.isAuthenticated) {
      return _SignedOutView(
        emailController: _emailController,
        passwordController: _passwordController,
        isLoading: auth.isLoading,
        errorMessage: auth.errorMessage,
        onSubmit: () => _handleSignIn(auth),
      );
    }
    if (!auth.isAdmin) {
      return _UnauthorizedView(
        email: auth.currentUser?.email ?? '',
        isLoading: auth.isLoading,
        onSignOut: auth.signOut,
      );
    }
    return _AdminUploadView(
      auth: auth,
      resume: resume,
      successMessage: _successMessage,
      onChoosePdf: () => _handlePickAndUpload(auth, resume),
      onSignOut: auth.signOut,
    );
  }
}

class _AdminHeader extends StatelessWidget {
  const _AdminHeader({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 16, 18),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primaryAccentSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.admin_panel_settings_outlined,
              size: 20,
              color: AppColors.primaryAccentHover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text('Resume Admin Portal', style: AppTypography.titleLarge),
          ),
          Semantics(
            button: true,
            label: 'Close admin dialog',
            child: IconButton(
              onPressed: onClose,
              tooltip: 'Close (Esc)',
              icon: const Icon(Icons.close_rounded),
              color: AppColors.primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

class _SignedOutView extends StatelessWidget {
  const _SignedOutView({
    required this.emailController,
    required this.passwordController,
    required this.isLoading,
    required this.errorMessage,
    required this.onSubmit,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool isLoading;
  final String? errorMessage;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Sign in with your administrator account to update the live resume PDF.',
          style: AppTypography.bodyMedium,
        ),
        if (!kFirebaseConfigured) ...[
          const SizedBox(height: 12),
          const _StatusBanner(
            message:
                'Firebase is not configured yet (kFirebaseConfigured = false).',
            isSuccess: false,
          ),
        ],
        const SizedBox(height: 18),
        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          decoration: const InputDecoration(
            labelText: 'Admin Email',
            hintText: 'you@example.com',
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: passwordController,
          obscureText: true,
          onSubmitted: (_) => onSubmit(),
          decoration: const InputDecoration(
            labelText: 'Password',
          ),
        ),
        if (errorMessage != null) ...[
          const SizedBox(height: 14),
          _StatusBanner(message: errorMessage!, isSuccess: false),
        ],
        const SizedBox(height: 20),
        Semantics(
          button: true,
          label: 'Sign in to admin portal',
          child: PrimaryButton(
            label: 'Sign In',
            icon: Icons.login_rounded,
            isLoading: isLoading,
            onPressed: onSubmit,
          ),
        ),
      ],
    );
  }
}

class _UnauthorizedView extends StatelessWidget {
  const _UnauthorizedView({
    required this.email,
    required this.isLoading,
    required this.onSignOut,
  });

  final String email;
  final bool isLoading;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _StatusBanner(
          message: 'This account is not authorized to update the resume.',
          isSuccess: false,
        ),
        const SizedBox(height: 14),
        Text(
          'Signed in as $email without the admin claim.',
          style: AppTypography.bodyMedium,
        ),
        const SizedBox(height: 20),
        PrimaryButton(
          label: 'Sign Out',
          variant: PrimaryButtonVariant.outlined,
          icon: Icons.logout_rounded,
          isLoading: isLoading,
          onPressed: onSignOut,
        ),
      ],
    );
  }
}

class _AdminUploadView extends StatelessWidget {
  const _AdminUploadView({
    required this.auth,
    required this.resume,
    required this.successMessage,
    required this.onChoosePdf,
    required this.onSignOut,
  });

  final AdminAuthProvider auth;
  final ResumeProvider resume;
  final String? successMessage;
  final VoidCallback onChoosePdf;
  final VoidCallback onSignOut;

  String _formatDate(DateTime dt) {
    final local = dt.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${local.year}-${two(local.month)}-${two(local.day)} '
        '${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final active = resume.activeResume;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Current Active Resume', style: AppTypography.labelSmall),
              const SizedBox(height: 6),
              Text(active.fileName, style: AppTypography.titleMedium),
              const SizedBox(height: 4),
              Text(
                'Updated: ${_formatDate(active.updatedAt)} • '
                '${resume.isUsingBundledFallback ? 'Bundled Fallback' : 'Firebase Storage'}',
                style: AppTypography.labelSmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        if (resume.isUploading) ...[
          const LinearProgressIndicator(
            color: AppColors.primaryAccentHover,
            backgroundColor: AppColors.border,
          ),
          const SizedBox(height: 14),
        ],
        if (resume.errorMessage != null) ...[
          _StatusBanner(message: resume.errorMessage!, isSuccess: false),
          const SizedBox(height: 14),
        ],
        if (successMessage != null) ...[
          _StatusBanner(message: successMessage!, isSuccess: true),
          const SizedBox(height: 14),
        ],
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            Semantics(
              button: true,
              label: 'Choose PDF resume file to upload',
              child: PrimaryButton(
                label: 'Choose PDF',
                icon: Icons.upload_file_rounded,
                isLoading: resume.isUploading,
                onPressed: onChoosePdf,
              ),
            ),
            Semantics(
              button: true,
              label: 'Sign out of admin portal',
              child: PrimaryButton(
                label: 'Sign Out',
                variant: PrimaryButtonVariant.outlined,
                icon: Icons.logout_rounded,
                isLoading: auth.isLoading,
                onPressed: onSignOut,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Accepted format: PDF (.pdf), max 10 MB.',
          style: AppTypography.labelSmall,
        ),
      ],
    );
  }
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.message,
    required this.isSuccess,
  });

  final String message;
  final bool isSuccess;

  @override
  Widget build(BuildContext context) {
    final color = isSuccess ? AppColors.success : AppColors.warning;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isSuccess
                ? Icons.check_circle_outline_rounded
                : Icons.info_outline_rounded,
            size: 18,
            color: color,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
