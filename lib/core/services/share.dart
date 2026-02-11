import 'package:share_plus/share_plus.dart';

class AppShare {
  AppShare._();

  static Future<void> shareText(String text, {String? subject}) async {
    await Share.share(text, subject: subject);
  }

  static Future<void> sharePost({
    required String title,
    required String description,
    required String url,
  }) async {
    final content =
        '''
$title

$description

$url
''';

    await Share.share(content, subject: title);
  }

  static Future<void> shareApp({
    required String appName,
    required String playStoreLink,
  }) async {
    await Share.share('Download $appName 🚀\n$playStoreLink', subject: appName);
  }
}
