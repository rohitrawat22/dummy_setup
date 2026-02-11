import 'package:url_launcher/url_launcher.dart';

class AppLauncher {
  AppLauncher._();

  static Future<void> openDialer(String phoneNumber) async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not open dialer';
    }
  }

  static Future<void> openEmail({
    required String email,
    String? subject,
    String? body,
  }) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        if (subject != null) 'subject': subject,
        if (body != null) 'body': body,
      },
    );

    if (!await launchUrl(uri)) {
      throw 'Could not open email app';
    }
  }

  /// 🌐 Open Website
  static Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not open url';
    }
  }

  static Future<void> openWhatsApp({
    required String phoneNumber,
    String message = '',
  }) async {
    final String encodedMessage = Uri.encodeComponent(message);

    final Uri uri = Uri.parse(
      "https://wa.me/$phoneNumber?text=$encodedMessage",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'WhatsApp not installed';
    }
  }

  static Future<void> openFacebook({
    required String pageId, // OR username
    String? fallbackUrl, // web url
  }) async {
    final Uri fbAppUri = Uri.parse('fb://page/$pageId');
    final Uri fbWebUri = Uri.parse(
      fallbackUrl ?? 'https://www.facebook.com/$pageId',
    );

    // Try Facebook App
    if (await canLaunchUrl(fbAppUri)) {
      await launchUrl(fbAppUri);
    } else {
      // Fallback to browser
      await launchUrl(fbWebUri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openInstagram({required String username}) async {
    final Uri igAppUri = Uri.parse('instagram://user?username=$username');
    final Uri igWebUri = Uri.parse('https://www.instagram.com/$username/');

    if (await canLaunchUrl(igAppUri)) {
      await launchUrl(igAppUri);
    } else {
      await launchUrl(igWebUri, mode: LaunchMode.externalApplication);
    }
  }

  static Future<void> openYouTube({
    String? channelId,
    String? videoId,
    String? fallbackUrl,
  }) async {
    late Uri appUri;
    late Uri webUri;

    if (videoId != null) {
      appUri = Uri.parse('vnd.youtube://$videoId');
      webUri = Uri.parse('https://www.youtube.com/watch?v=$videoId');
    } else if (channelId != null) {
      appUri = Uri.parse('vnd.youtube://channel/$channelId');
      webUri = Uri.parse('https://www.youtube.com/channel/$channelId');
    } else if (fallbackUrl != null) {
      appUri = Uri.parse(fallbackUrl);
      webUri = Uri.parse(fallbackUrl);
    } else {
      throw 'YouTube channelId or videoId is required';
    }

    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri);
    } else {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  }
}
