/// Whether the current platform can hand out the signed Android APK.
///
/// Always false outside the browser: an installed Android app has no reason
/// to download itself, and VM widget tests never render the button.
bool get canDownloadApk => false;

/// No-op outside the browser.
void downloadApk() {}
