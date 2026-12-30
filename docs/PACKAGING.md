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

```bash
flutter build appbundle --release
```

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

The background image picker needs `zenity`, which the Flatpak does not bundle yet.
