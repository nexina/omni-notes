; Inno Setup script. Run `flutter build windows --release` first, then compile this file.
#define MyAppName "Omni Notes"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Rakibul Hasan"
#define MyAppURL "https://nexina.github.io/omni/index.html"
#define MyAppExeName "OmniNotes.exe"
#define Root "..\.."

[Setup]
; AppId identifies this application for upgrades and uninstall. Do not change it.
AppId={{D855A209-ECE1-4313-810C-F112396BF3A1}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
DefaultDirName=C:\NEXINA\Apps\Omni\{#MyAppName}
DisableDirPage=yes
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\{#MyAppExeName}
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequiredOverridesAllowed=commandline
OutputDir={#Root}\build\installer
OutputBaseFilename=omni_notes_setup
SetupIconFile={#Root}\windows\runner\resources\app_icon.ico
SolidCompression=yes
WizardStyle=classic

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "{#Root}\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Excludes: "*.msix"

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent
