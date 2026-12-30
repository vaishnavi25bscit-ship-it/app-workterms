import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:workterms/core/theme/app_colors.dart';
import 'package:workterms/core/utils/apk_download.dart';
import 'package:workterms/core/utils/apk_info.dart';

/// Web-only call-to-action that downloads the signed Android APK hosted with
/// the web build (`web/downloads/WORKTERMS-v1.0.0-release.apk`).
///
/// Renders nothing on Android/iOS/desktop or in VM widget tests, so the
/// native app experience and test suite are unchanged.
class ApkDownloadButton extends StatelessWidget {
  const ApkDownloadButton({
    super.key,
    this.topSpacing = 0,
    this.onDark = false,
    this.alignment = Alignment.centerLeft,
  });

  /// Space above the button; ignored when the button is not shown.
  final double topSpacing;

  /// Use light text and a translucent surface on navy backgrounds, such as
  /// the onboarding screen.
  final bool onDark;

  /// Horizontal placement of the button within its parent.
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb || !canDownloadApk) return const SizedBox.shrink();

    final AppPalette palette = context.palette;
    final bool darkTheme = Theme.of(context).brightness == Brightness.dark;
    final Color titleColor = onDark ? Colors.white : palette.textPrimary;
    final Color subtitleColor = onDark
        ? Colors.white.withValues(alpha: 0.66)
        : palette.textMuted;
    final Color accent = onDark ? AppColors.goldBright : palette.gold;
    final Color surfaceColor = onDark
        ? Colors.white.withValues(alpha: 0.07)
        : darkTheme
            ? AppColors.gold.withValues(alpha: 0.10)
            : AppColors.navy.withValues(alpha: 0.04);
    final Color iconBackground = AppColors.gold.withValues(
      alpha: onDark || darkTheme ? 0.20 : 0.18,
    );
    final Color borderColor = AppColors.gold.withValues(
      alpha: onDark ? 0.45 : 0.55,
    );

    return Padding(
      padding: EdgeInsets.only(top: topSpacing),
      child: Align(
        alignment: alignment,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Material(
            color: surfaceColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: borderColor),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              key: const Key('apk_download_button'),
              onTap: () {
                downloadApk();
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    content: Text(
                      'Downloading $kApkFileName — check your browser downloads.',
                    ),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 11,
                ),
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: iconBackground,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.android_rounded,
                        size: 22,
                        color: accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            'Download Android APK',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.2,
                              fontWeight: FontWeight.w700,
                              color: titleColor,
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            '$kApkVersionLabel  •  $kApkSizeLabel  •  Signed release',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.6,
                              fontWeight: FontWeight.w500,
                              color: subtitleColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.download_rounded, size: 21, color: accent),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
