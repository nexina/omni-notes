# Building & Packaging

Run all commands from the repository root. Before a release, update the version in
`pubspec.yaml`, `snapcraft.yaml`, `setup/windows/install.iss` and
`linux/nexina.omni.notes.metainfo.xml`.

## Windows

```bash
flutter build windows --release
```

- **Microsoft Store (MSIX):** `dart run msix:create`. The `identity_name` in
  `pubspec.yaml` must match the name reserved in Partner Center.
- **Installer:** compile `setup/windows/install.iss` with Inno Setup. The result is
  written to `build/installer/`.

## Android

For a Play Store build, put a `.env` file in the project root (never commit it):

```
KEY_ALIAS=upload
KEY_PASSWORD=...
STORE_PASSWORD=...
STORE_FILE=upload-keystore.jks   # relative to android/app
```

```bash
flutter build appbundle --release
```

Without `.env` the build is signed with the debug key, which the Play Store rejects.

## Linux (Snap)

```bash
snapcraft pack --use-lxd
snapcraft register omni-notes                                   # first time only
snapcraft upload --release=edge omni-notes_1.0.0_amd64.snap
snapcraft release omni-notes <revision> stable                  # after testing edge
```

## Linux (Flatpak)

```bash
flutter build linux --release
flatpak install flathub org.freedesktop.Platform//24.08 org.freedesktop.Sdk//24.08
flatpak-builder --user --install --force-clean build-dir flatpak/nexina.omni.notes.yml
```

## Reminders

| Platform | Delivered when the app is closed |
| --- | --- |
| Android | Yes. Some manufacturers' battery savers can delay or block them. |
| Windows | Yes. Deleting a reminder also removes its notification. |
| Linux | No. Linux has no notification scheduler; missed ones show at next start. |

Google Play restricts `USE_EXACT_ALARM` to alarm and calendar apps. If a review
rejects it, keep only `SCHEDULE_EXACT_ALARM` (and remove its `maxSdkVersion`).
