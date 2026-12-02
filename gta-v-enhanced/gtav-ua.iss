; Інсталятор українізатора GTA V Enhanced, Inno Setup 6. Збірка: installer\make.ps1
; Файлів гри в інсталяторі НЕМАЄ: лише патчі HDiffPatch (оригінал <гра>\<шлях> → <гра>\mods\<шлях>), застосовуються на ПК гравця.
; Оригінали гри не змінюються; мод вантажить RageOpenV (гравець ставить сам — «DO NOT REDISTRIBUTE») через Ultimate ASI Loader.
#define AppVer "1.0"
#define SiteUrl "https://gamerent.com.ua"
#define DonateUrl "https://send.monobank.ua/jar/Ry1LdCDFF"
#define RovUrl "https://www.gta5-mods.com/scripts/rageopenv"
#define Payload "C:\flgta\inst\payload"

[Setup]
AppId={{8C2E5A17-4B9D-4F31-A6E2-0D7B3C9F5E64}
AppName=Українізатор GTA V Enhanced
AppVersion={#AppVer}
AppPublisher=Українізатори ігор (неофіційно, безкоштовно)
AppPublisherURL={#SiteUrl}
AppSupportURL={#SiteUrl}
AppUpdatesURL={#SiteUrl}
DefaultDirName={code:GameDir}
DirExistsWarning=no
AppendDefaultDirName=no
DefaultGroupName=Українізатор GTA V
DisableProgramGroupPage=yes
UsePreviousAppDir=yes
OutputDir=..\build
OutputBaseFilename=GTAV-Enhanced-Ukrainian-{#AppVer}-setup
Compression=lzma2/fast
SolidCompression=no
DiskSpanning=yes
DiskSliceSize=max
ExtraDiskSpaceRequired=9800000000
PrivilegesRequired=admin
WizardStyle=modern
UninstallDisplayName=Українізатор GTA V Enhanced
UninstallFilesDir={app}\UkrainianUninstall
InfoBeforeFile=readme-uk.txt

[Languages]
Name: "uk"; MessagesFile: "compiler:Languages\Ukrainian.isl"

[Messages]
SelectDirLabel3=Оберіть теку гри (у ній є GTA5_Enhanced.exe), наприклад …\steamapps\common\Grand Theft Auto V Enhanced.
SelectDirBrowseLabel=Якщо теку знайдено неправильно, натисніть «Огляд».
WelcomeLabel2=Буде встановлено [name/ver] (сюжетний режим).%n%nОфіційна сторінка й нові версії українізатора: {#SiteUrl}%n%nУкраїнізатор безкоштовний.

[Types]
Name: "full"; Description: "Текст і озвучка"
Name: "text"; Description: "Лише текст (субтитри й інтерфейс)"

[Components]
Name: "text"; Description: "Текст: інтерфейс і субтитри, українські шрифти"; Types: full text; Flags: fixed
Name: "voice"; Description: "Українська озвучка (синтетичні голоси, ~62 000 реплік)"; Types: full

[Files]
Source: "{#Payload}\hpatchz.exe"; DestDir: "{tmp}\ua"; Flags: ignoreversion deleteafterinstall
Source: "{#Payload}\xinput1_4.dll"; DestDir: "{app}"; Check: NoAsiLoader; Flags: ignoreversion
Source: "readme-uk.txt"; DestDir: "{app}\UkrainianUninstall"; Flags: ignoreversion
Source: "toggle.ps1"; DestDir: "{app}\UkrainianUninstall"; Flags: ignoreversion

[Icons]
Name: "{group}\Українізатор GTA V — вимкнути (для GTA Online)"; Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\UkrainianUninstall\toggle.ps1"" off"; WorkingDir: "{app}"
Name: "{group}\Українізатор GTA V — увімкнути"; Filename: "powershell.exe"; Parameters: "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File ""{app}\UkrainianUninstall\toggle.ps1"" on"; WorkingDir: "{app}"
Name: "{group}\Українізатор GTA V — прочитай мене"; Filename: "{app}\UkrainianUninstall\readme-uk.txt"

[UninstallDelete]
Type: files; Name: "{app}\xinput1_4.dll.ua-off"

[Run]
Filename: "{#RovUrl}"; Description: "Відкрити сторінку RageOpenV (потрібен для роботи українізатора)"; Flags: postinstall shellexec nowait skipifsilent; Check: NoRageOpenV

[Code]
const
  SteamAppId = '3240220';
  GameSub = 'steamapps\common\Grand Theft Auto V Enhanced';

var
  LComp, LRel, LPatch, LSha: TArrayOfString;
  LOld, LNew: array of Int64;

procedure Add(Comp, Rel, Patch, OldSize, NewSize, Sha: String);
var
  N: Integer;
begin
  N := GetArrayLength(LRel);
  SetArrayLength(LComp, N + 1); SetArrayLength(LRel, N + 1); SetArrayLength(LPatch, N + 1); SetArrayLength(LSha, N + 1);
  SetArrayLength(LOld, N + 1); SetArrayLength(LNew, N + 1);
  LComp[N] := Comp; LRel[N] := Rel; LPatch[N] := Patch; LOld[N] := StrToInt64(OldSize); LNew[N] := StrToInt64(NewSize); LSha[N] := Sha;
end;

#include "gen.iss"

[Code]
function IsGame(Dir: String): Boolean;
begin
  Result := FileExists(AddBackslash(Dir) + 'GTA5_Enhanced.exe') and FileExists(AddBackslash(Dir) + 'update\update2.rpf');
end;

function NoAsiLoader: Boolean;
begin
  Result := not FileExists(ExpandConstant('{app}\xinput1_4.dll')) and not FileExists(ExpandConstant('{app}\dinput8.dll'))
            and not FileExists(ExpandConstant('{app}\version.dll'));
end;

function NoRageOpenV: Boolean;
begin
  Result := not FileExists(ExpandConstant('{app}\RageOpenV.asi')) and not FileExists(ExpandConstant('{app}\plugins\RageOpenV.asi'))
            and not FileExists(ExpandConstant('{app}\scripts\RageOpenV.asi'));
end;

{ Бібліотеки Steam: рядки  "path"  "D:\\SteamLibrary"  у libraryfolders.vdf }
function FromLibraries(Steam: String): String;
var
  Lines: TArrayOfString;
  I, P: Integer;
  S: String;
begin
  Result := '';
  if not LoadStringsFromFile(Steam + '\steamapps\libraryfolders.vdf', Lines) then Exit;
  for I := 0 to GetArrayLength(Lines) - 1 do
  begin
    S := Trim(Lines[I]);
    if Pos('"path"', S) = 1 then
    begin
      Delete(S, 1, 6);
      S := Trim(S);
      P := Length(S);
      if (P > 2) then
      begin
        S := Copy(S, 2, P - 2);
        StringChangeEx(S, '\\', '\', True);
        if IsGame(S + '\' + GameSub) then
        begin
          Result := S + '\' + GameSub;
          Exit;
        end;
      end;
    end;
  end;
end;

function GameDir(Param: String): String;
var
  S: String;
begin
  if RegQueryStringValue(HKLM64, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App ' + SteamAppId,
                         'InstallLocation', S) and IsGame(S) then begin Result := S; Exit; end;
  if RegQueryStringValue(HKCU, 'Software\Valve\Steam', 'SteamPath', S) then
  begin
    StringChangeEx(S, '/', '\', True);
    if IsGame(S + '\' + GameSub) then begin Result := S + '\' + GameSub; Exit; end;
    Result := FromLibraries(S);
    if Result <> '' then Exit;
  end;
  Result := ExpandConstant('{commonpf32}\Steam\') + GameSub;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
begin
  Result := True;
  if (CurPageID = wpSelectDir) and not IsGame(WizardDirValue) then
  begin
    MsgBox('У цій теці гри не знайдено (немає GTA5_Enhanced.exe). Оберіть теку ...\Grand Theft Auto V Enhanced.', mbError, MB_OK);
    Result := False;
  end;
end;

function SizeOf(Path: String): Int64;
begin
  if not FileSize64(Path, Result) then Result := -1;
end;

function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  I: Integer;
  Bad: String;
begin
  Result := '';
  InitList;
  Bad := '';
  for I := 0 to GetArrayLength(LRel) - 1 do
    if WizardIsComponentSelected(LComp[I]) and (SizeOf(ExpandConstant('{app}\') + LRel[I]) <> LOld[I]) then
      Bad := Bad + #13#10 + '  ' + LRel[I];
  if Bad <> '' then
    Result := 'Ці файли гри відрізняються від версії, під яку зроблено українізатор (GTA V Enhanced у Steam):' + Bad + #13#10#13#10 +
              'Перевірте цілісність файлів гри в Steam (Властивості → Встановлені файли → Перевірити) і запустіть інсталятор ще раз. ' +
              'Якщо гру оновлено — дочекайтеся нової версії українізатора на {#SiteUrl}.';
end;

procedure ApplyPatches;
var
  I, Code: Integer;
  S, T, Hp, Failed: String;
begin
  Hp := ExpandConstant('{tmp}\ua\hpatchz.exe');
  Failed := '';
  for I := 0 to GetArrayLength(LRel) - 1 do
  begin
    if not WizardIsComponentSelected(LComp[I]) then Continue;
    S := ExpandConstant('{app}\') + LRel[I];
    T := ExpandConstant('{app}\mods\') + LRel[I];
    WizardForm.StatusLabel.Caption := 'Створення українського архіву (може тривати кілька хвилин): ' + LRel[I];
    WizardForm.ProgressGauge.Position := WizardForm.ProgressGauge.Max * I div GetArrayLength(LRel);
    ForceDirectories(ExtractFileDir(T));
    DeleteFile(T + '.ua_tmp');
    if Exec(Hp, '-f "' + S + '" "' + ExpandConstant('{tmp}\ua\') + LPatch[I] + '" "' + T + '.ua_tmp"', '',
            SW_HIDE, ewWaitUntilTerminated, Code) and (Code = 0) and (SizeOf(T + '.ua_tmp') = LNew[I]) and (GetSHA1OfFile(T + '.ua_tmp') = LSha[I]) then
    begin
      DeleteFile(T);
      RenameFile(T + '.ua_tmp', T);
    end
    else
    begin
      DeleteFile(T + '.ua_tmp');
      Failed := Failed + #13#10 + '  ' + LRel[I];
    end;
  end;
  if Failed <> '' then
    MsgBox('Не вдалося створити:' + Failed + #13#10#13#10 +
           'Перевірте цілісність файлів гри в Steam і місце на диску, потім встановіть українізатор ще раз.', mbError, MB_OK);
end;

procedure OpenUrl(Url: String);
var
  Code: Integer;
begin
  ShellExec('open', Url, '', '', SW_SHOWNORMAL, ewNoWait, Code);
end;

procedure SiteClick(Sender: TObject);
begin
  OpenUrl('{#SiteUrl}');
end;

procedure DonateClick(Sender: TObject);
begin
  OpenUrl('{#DonateUrl}');
end;

procedure CurPageChanged(CurPageID: Integer);
var
  B: TNewButton;
  L: TNewStaticText;
begin
  if CurPageID <> wpFinished then Exit;
  if NoRageOpenV then
    WizardForm.FinishedLabel.Caption := WizardForm.FinishedLabel.Caption + #13#10#13#10 +
      'ВАЖЛИВО: у теці гри немає RageOpenV.asi — без нього українізатор не працює. ' +
      'Завантажте його з офіційної сторінки (відкриється після «Завершити») і покладіть поруч із GTA5_Enhanced.exe.';
  L := TNewStaticText.Create(WizardForm);
  L.Parent := WizardForm.FinishedPage;
  L.Left := WizardForm.FinishedLabel.Left;
  L.Top := WizardForm.FinishedPage.Height - ScaleY(80);
  L.Caption := 'Українізатор безкоштовний. Якщо сподобався — можна підтримати нові переклади.';
  B := TNewButton.Create(WizardForm);
  B.Parent := WizardForm.FinishedPage;
  B.Left := WizardForm.FinishedLabel.Left;
  B.Top := WizardForm.FinishedPage.Height - ScaleY(56);
  B.Width := ScaleX(150);
  B.Height := ScaleY(26);
  B.Caption := 'Сайт українізаторів';
  B.OnClick := @SiteClick;
  B := TNewButton.Create(WizardForm);
  B.Parent := WizardForm.FinishedPage;
  B.Left := WizardForm.FinishedLabel.Left + ScaleX(160);
  B.Top := WizardForm.FinishedPage.Height - ScaleY(56);
  B.Width := ScaleX(150);
  B.Height := ScaleY(26);
  B.Caption := 'Підтримати проєкт';
  B.OnClick := @DonateClick;
end;

procedure CurStepChanged(CurStep: TSetupStep);
begin
  if CurStep = ssPostInstall then ApplyPatches;
end;

{ Видалення: прибрати створені архіви з mods (оригінали гри не чіпалися) }
procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
var
  I: Integer;
begin
  if CurUninstallStep <> usUninstall then Exit;
  InitList;
  for I := 0 to GetArrayLength(LRel) - 1 do
    DeleteFile(ExpandConstant('{app}\mods\') + LRel[I]);
end;
