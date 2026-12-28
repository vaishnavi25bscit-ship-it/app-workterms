# apk/

Release APKs are copied here after a build. Generated artifacts — do not edit by hand.

- `workterms-1.0.0.apk` — WORKTERMS 1.0.0 release build, package ID `com.workterms.workterms`.

Rebuild and copy from `Source-Code/`:

```powershell
flutter build apk --release
Copy-Item build\app\outputs\flutter-apk\app-release.apk ..\apk\workterms-1.0.0.apk
```

Install on a connected phone with `adb install -r workterms-1.0.0.apk`, or with
`flutter install` from `Source-Code/`.

Release builds are signed with the private upload key referenced by
`Source-Code/android/key.properties` (git-ignored). If that file is absent, Gradle falls
back to debug signing so a build can still complete. Never commit `key.properties`,
`*.jks` or `local.properties`.
