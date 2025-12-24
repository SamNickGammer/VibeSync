[Setup]
AppId=B9F6E402-0CAE-4045-BDE6-14BD6C39C4EA
AppVersion=1.12.0+25
AppName=VibeSync
AppPublisher=samnickgammer
AppPublisherURL=https://github.com/samnickgammer/Harmony-Music
AppSupportURL=https://github.com/samnickgammer/Harmony-Music
AppUpdatesURL=https://github.com/samnickgammer/Harmony-Music
DefaultDirName={autopf}\harmonymusic
DisableProgramGroupPage=yes
OutputDir=.
OutputBaseFilename=harmonymusic-1.12.0
Compression=lzma
SolidCompression=yes
SetupIconFile=..\..\windows\runner\resources\app_icon.ico
WizardStyle=modern
PrivilegesRequired=lowest
LicenseFile=..\..\LICENSE
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\..\build\windows\x64\runner\Release\vibesync.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; NOTE: Don't use "Flags: ignoreversion" on any shared system files

[Icons]
Name: "{autoprograms}\VibeSync"; Filename: "{app}\vibesync.exe"
Name: "{autodesktop}\VibeSync"; Filename: "{app}\vibesync.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\vibesync.exe"; Description: "{cm:LaunchProgram,{#StringChange('VibeSync', '&', '&&')}}"; Flags: nowait postinstall skipifsilent
