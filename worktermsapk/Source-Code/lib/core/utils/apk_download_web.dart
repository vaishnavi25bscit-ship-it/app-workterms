import 'package:web/web.dart' as web;

import 'package:workterms/core/utils/apk_info.dart';

/// The browser build serves the signed APK from `downloads/` next to the app,
/// so a download can be triggered straight from the browser.
bool get canDownloadApk => true;

/// Starts a browser download of the signed release APK.
///
/// A hidden anchor with the `download` attribute is clicked inside the user
/// gesture that triggered the button, which keeps the browser from navigating
/// away from the app.
void downloadApk() {
  final web.HTMLAnchorElement anchor =
      web.document.createElement('a') as web.HTMLAnchorElement;
  anchor
    ..href = kApkDownloadPath
    ..download = kApkFileName
    ..rel = 'noopener'
    ..style.display = 'none';
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
}
