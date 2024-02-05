import 'package:url_launcher/url_launcher.dart';

class CustomURLLauncher {
  Future<bool> execute(String url) async {
    final Uri uri = Uri.parse(url);
    final launched = await launchUrl(uri);
    return launched;
  }
}
