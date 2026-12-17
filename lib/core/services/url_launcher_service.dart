import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'url_launcher_service.g.dart';

/// Launches external HTTP/HTTPS product links safely.
class UrlLauncherService {
  Future<bool> openExternalUrl(String rawUrl) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return false;

    final normalized = trimmed.contains('://') ? trimmed : 'https://$trimmed';
    final uri = Uri.tryParse(normalized);
    if (uri == null || (uri.scheme != 'http' && uri.scheme != 'https')) {
      return false;
    }

    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

@Riverpod(keepAlive: true)
UrlLauncherService urlLauncherService(Ref ref) {
  return UrlLauncherService();
}
