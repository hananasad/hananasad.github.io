import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Safe helpers for clipboard copy, external URLs, and mailto drafts.
abstract final class UrlHelpers {
  static Future<void> copyToClipboard(
    BuildContext context,
    String text, {
    String? feedbackMessage,
  }) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!context.mounted) return;
    _showSnackBar(context, feedbackMessage ?? 'Copied "$text" to clipboard.');
  }

  static Future<void> launchExternalUrl(
    BuildContext context,
    String? url, {
    required String label,
  }) async {
    if (url == null || url.trim().isEmpty) {
      _showSnackBar(context, '$label link has not been configured yet.');
      return;
    }

    final uri = Uri.tryParse(url);
    if (uri == null) {
      _showSnackBar(context, 'Invalid $label URL.');
      return;
    }

    final launched = await launchUrl(uri, webOnlyWindowName: '_blank');
    if (!launched && context.mounted) {
      _showSnackBar(context, 'Could not open $label.');
    }
  }

  static Future<void> launchMailto(
    BuildContext context, {
    required String to,
    String? subject,
    String? body,
  }) async {
    final queryParams = <String, String>{};
    if (subject != null && subject.trim().isNotEmpty) {
      queryParams['subject'] = subject.trim();
    }
    if (body != null && body.trim().isNotEmpty) {
      queryParams['body'] = body.trim();
    }

    final uri = Uri(
      scheme: 'mailto',
      path: to,
      query: queryParams.isEmpty
          ? null
          : queryParams.entries
              .map((e) =>
                  '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
              .join('&'),
    );

    final launched = await launchUrl(uri);
    if (!launched && context.mounted) {
      _showSnackBar(
        context,
        'Could not open email client. You can reach out at $to.',
      );
    }
  }

  static void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
