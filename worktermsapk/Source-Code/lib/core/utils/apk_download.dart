// Entry point for starting the APK download from Dart code.
//
// Conditional import picks the browser implementation on the web and a no-op
// stub everywhere else (Android, iOS, desktop and VM tests).
export 'package:workterms/core/utils/apk_download_stub.dart'
    if (dart.library.js_interop) 'apk_download_web.dart';
