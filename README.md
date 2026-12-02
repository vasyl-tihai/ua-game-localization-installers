# Ukrainian localization installers (gamerent)

Source code of the Windows installers for our free fan Ukrainian localizations published on Nexus Mods:

| Game | Nexus Mods | Installer version |
|---|---|---|
| The Witcher 3: Wild Hunt (Remastered) — Ukrainian voice-over | https://www.nexusmods.com/witcher3/mods/14738 | 1.0 |
| The Blood of Dawnwalker — Ukrainian text + voice-over | https://www.nexusmods.com/thebloodofdawnwalker/mods/766 | 3.0 |
| STAR WARS Galactic Racer — Ukrainian text + voice-over | https://www.nexusmods.com/starwarsgalacticracer/mods/68 | 2.0 |
| CONTROL Resonant — Ukrainian voice-over | https://www.nexusmods.com/controlresonant/mods/208 | 1.0 |
| Grand Theft Auto IV: The Complete Edition — Ukrainian text + voice-over | https://www.nexusmods.com/gta4/mods/1703 | 1.0 |
| Phantom Blade Zero — Ukrainian text + voice-over | https://www.nexusmods.com/phantombladezero/mods/954 | 1.0 |
| Onimusha: Way of the Sword — Ukrainian text + voice-over | https://www.nexusmods.com/onimushawayofthesword/mods/389 | 1.0 |
| STAR WARS Zero Company — Ukrainian text + voice-over | https://gamerent.com.ua/en/ukrainizatory/star-wars-zero-company | 1.0 |
| 007 First Light — Ukrainian language unlock + voice-over | https://gamerent.com.ua/en/ukrainizatory/007-first-light | 1.1 |
| Grand Theft Auto V Enhanced — Ukrainian text + voice-over (story mode) | https://gamerent.com.ua/en/ukrainizatory/grand-theft-auto-v | 1.0 |

Each installer is a plain [Inno Setup 6](https://jrsoftware.org/isinfo.php) script (`*.iss`, Pascal Script in the `[Code]`
section). Comments in the scripts are in Ukrainian; a summary of what each one does is below.

## What the installers do

**The Blood of Dawnwalker** (`the-blood-of-dawnwalker/dawnwalker-ua.iss`)
- Finds the game folder (Steam libraries) or asks for it.
- Copies `zz_Ukrainian_P.pak` (text) and optionally `zz_UkrainianVO_P.pak` (voice) to `<game>\Dawnwalker\Content\Paks\~mods`.
- Since 3.0 the voice pak fills the Italian voice slot (English stays untouched). The optional "instead of English"
  component runs `slot_en.ps1`, which uses repak (MIT/Apache-2.0) to repack the voice files into the English slot.
- In `<game>\Dawnwalker\Content\Movies`, puts our Ukrainian subtitles (`*.srt`) for the intro/credits into the Czech
  slot and copies the game's own English warning movies into that slot; replaced originals are kept as `*.orig`.
- Uninstall removes the paks and restores the `*.orig` files.

**STAR WARS Galactic Racer** (`star-wars-galactic-racer/swgr-ua.iss`)
- Copies `pakchunk99-Ukrainian_P.pak/.utoc/.ucas` (text) and optionally `pakchunk98-UkrainianVO_P.pak/.utoc/.ucas` (voice)
  to `<game>\Griffin\Content\Paks`.
- Sets `GameLanguage=uk` in `%LOCALAPPDATA%\StarWarsGalacticRacer\Saved\Config\Windows\GameUserSettings.ini`.
- If the Russian fan localization `pakchunk99-Russian_P.*` is present (it would override our text), renames it to
  `*.off` while installed; uninstall renames it back.

**Onimusha: Way of the Sword** (`onimusha-way-of-the-sword/oni-ua.iss`)
- Finds the game folder (Steam app 2638890, folder with `OnimushaWotS.exe`) or asks for it.
- Copies `dinput8.dll` (REFramework by praydog, MIT — the game checks its pak files and ignores `pak_mods` without it)
  to the game folder, and `re_chunk_000.pak.patch_002.pak` (text, in the Russian language slot) plus optionally
  `re_chunk_000.pak.patch_003.pak` (Wwise voice, in the Russian voice slot) to `<game>\pak_mods`. No game file is modified.
- Uninstall removes these files. `make_manual_zip.py` builds the same files as plain ZIPs ("Manual install ZIP", "Text only ZIP").

**STAR WARS Zero Company** (`star-wars-zero-company/zc-ua.iss`)
- Finds the game folder (Steam app 2075800, folder with `SWZeroCompany\Content\Paks\pakchunk0-Windows.pak`) or asks for it.
- Copies `pakchunk99-Windows_P.pak/.utoc/.ucas` (text: our `Game.locres` in the English slot + Ukrainian-capable fonts;
  voice: rebuilt Wwise banks and our `.wem` files) to `<game>\SWZeroCompany\Content\Paks`. No game file is modified.
- Uninstall removes these files. `make_manual_zip.py` builds the same three files as a plain ZIP ("Manual install ZIP").

**007 First Light** (`007-first-light/007fl-ua.iss`)
- Finds the game folder (Steam app 3768760, folder with `RetailFirstLight.exe` and `Runtime\packagedefinition.txt`) or asks for it.
- The official Ukrainian text is already in the game files but hidden; we do not redistribute game files. Two small service
  files are changed on the player's PC with HDiffPatch (sisong, MIT) patches built by `make.ps1` from `files.txt`:
  `Retail	humbs.dat` (adds `uk` to the text locales) and `Runtime\packagedefinition.txt` (patch level 1). The installer
  checks the originals by size + SHA-1, keeps them as `*.orig` and verifies the result by SHA-1.
- Optionally copies `chunk0patch1.rpkg` / `chunk1patch1.rpkg` (only our Ukrainian voice-over `.wem` files under the game's own
  resource IDs) to `<game>\Runtime`.
- Uninstall removes the archives and restores the `*.orig` files.

**Phantom Blade Zero** (`phantom-blade-zero/pbz-ua.iss`)
- Finds the game folder (Steam libraries, the folder is called `PBZ`) or asks for it.
- Copies `zz_UkrainianText_P.pak` (text: our `Game.locres` in the English slot + Ukrainian-capable UI font) and
  optionally `zz_UkrainianText_P.utoc/.ucas` (voice: our Wwise `.wem` files under the game's own chunk IDs) to
  `<game>\ProjectPBZ\Content\Paks\~mods`. No game file is modified; "Text only" removes the `.utoc/.ucas`.
- Uninstall removes these files. The same three files are published as a plain ZIP ("Manual install ZIP").

**The Witcher 3** (`the-witcher-3/witcher3-ua-vo.iss` + `W3UaVo.cs`)
- We do not redistribute game files. The installer ships only our audio (`ua_vo.bin`) and a small helper `W3UaVo.exe`
  built from `W3UaVo.cs` (≈100 lines of C#, no dependencies besides .NET Framework 4).
- `W3UaVo.exe <enpc.w3speech> <ua_vo.bin> <brpc.w3speech>` reads the player's own English speech file and writes the
  Brazilian-Portuguese speech slot (`content\content0\brpc.w3speech`) with our Ukrainian audio; lip-sync data and any
  lines we did not replace are taken from the player's English file. The previous `brpc.w3speech` is kept as `*.orig`.
- Sets the speech language to BR and the text language to UA in `Documents\The Witcher 3\*.settings`
  (previous values saved to `<game>\UkrainianVO\prev.ini`). Uninstall restores the language and the original file.
- `ua_vo.bin` format: `"UAVO"`, u32 version (1), u32 count, then count × (u32 line id, f32 duration, u32 length, wem bytes).
  `tools/w3speech.py` documents the `.w3speech` container format.

**CONTROL Resonant** (`control-resonant/control-resonant-ua-vo.iss` + `CrUaVo.cs`)
- We do not redistribute game files. The installer ships only our audio (`ua_vo.bin`) and a small helper `CrUaVo.exe`
  built from `CrUaVo.cs` (C#, .NET Framework 4, no other dependencies).
- `CrUaVo.exe <game>\data_pack2\pc <ua_vo.bin>` copies the smallest of the game's own archives under a new name
  (`…-u01.rmdblob`), appends our Ukrainian audio to it and rebuilds the Italian voice indexes (`*.rmdtoc`, LZ4-compressed
  logical index). The original indexes are kept as `*.rmdtoc.orig`; other archives are not touched. Our audio takes the
  Italian voice slot, so in game the player picks voice "Italiano" and subtitles "Українська".
- A state file `*.rmdtoc.uavo` (length + CRC of our index) detects game updates: if the index changed, the current one
  becomes the new `.orig`. `CrUaVo.exe --restore <data_pack2\pc>` (run on uninstall) restores the original indexes and
  removes our archives.
- `ua_vo.bin` format: `"UAVO"`, u32 version (1), u32 index count, then per index its name and entries — see the header
  comment in `CrUaVo.cs`.

**Grand Theft Auto IV: The Complete Edition** (`gta-iv/gtaiv-ua.iss` + generated `gen.iss`, `make.ps1`, `files.txt`)
- We do not redistribute game files. The installer ships only binary patches made with
  [HDiffPatch](https://github.com/sisong/HDiffPatch) (MIT) and its `hpatchz.exe`: original game file → our file
  (fonts, `american.gxt`/`russian.gxt` text for the main game, The Lost and Damned and The Ballad of Gay Tony; voice-over
  in the mission and cutscene `.rpf` audio archives).
- Before patching it checks the size of each original; each original is kept as `*.orig`, the patched result is checked
  by size and SHA-1 (listed in `gen.iss`, generated by `make.ps1` from `files.txt`). Uninstall restores the `*.orig` files.
- The translation replaces the English slot, so the game language stays English. The voice-over is an optional component.
- The payload is ~1.8 GB, so the installer is split by Inno Setup into `setup.exe` + `setup-1.bin` (distributed together
  in one ZIP). Building it needs the original game files and our localized files; `make.ps1` runs `hdiffz.exe` for each line
  of `files.txt` and then `ISCC.exe`.

**Grand Theft Auto V Enhanced** (`gta-v-enhanced/gtav-ua.iss` + generated `gen.iss`, `make.ps1`, `files.txt`, `toggle.ps1`)
- Finds the game folder (Steam app 3240220, folder with `GTA5_Enhanced.exe`) or asks for it. Story mode only.
- We do not redistribute game files. The installer ships only HDiffPatch (sisong, MIT) patches and `hpatchz.exe`: for each
  line of `files.txt` it builds our open (unencrypted) copy of a game archive from the player's own file —
  `<game>\<path>` → `<game>\mods\<path>` (text and fonts: `update\update.rpf`, `update\update2.rpf`; voice-over: the
  speech `.rpf` archives in `x64\audio\sfx`). Original game files are never modified. Each original is checked by size
  before patching and each result by size + SHA-1 (listed in `gen.iss`).
- The `mods` folder is loaded by RageOpenV. Its author asks not to redistribute it, so the installer does not ship it:
  the player downloads `RageOpenV.asi` from https://www.gta5-mods.com/scripts/rageopenv (the installer warns and offers
  to open that page if it is missing). Ultimate ASI Loader (`xinput1_4.dll`, ThirteenAG, MIT) is copied only if no ASI
  loader is present.
- GTA Online uses BattlEye, so the Start menu gets two shortcuts running `toggle.ps1 off|on`: it renames
  `xinput1_4.dll` ↔ `xinput1_4.dll.ua-off` (mods off for online / back on for story mode).
- The voice-over is an optional component. The payload is ~2.3 GB, so Inno Setup splits it into `setup.exe` +
  `setup-1.bin` (distributed together in one ZIP). Uninstall removes the `mods` archives we created.

No installer downloads anything, runs anything from the internet, or touches files outside the game folder and the
game's own settings files listed above. The only external programs run are `W3UaVo.exe` / `CrUaVo.exe` (built from this repo) and `hpatchz.exe` (GTA IV, GTA V, HDiffPatch, MIT); the GTA V
Start menu shortcuts run `toggle.ps1` (PowerShell, from this repo). On the finish page there are two optional buttons that open our website and a
voluntary donation page in the default browser.

## Manual install ZIPs (no .exe)

For The Witcher 3, CONTROL Resonant and GTA IV the mod pages also offer "gamerent.com.ua Manual install ZIP" — the same
installation done by a readable PowerShell script instead of an .exe (`<game>/manual-zip/`):
- `install.bat` / `uninstall.bat` run `install.ps1` / `uninstall.ps1` with Windows PowerShell 5.1.
- The C# code of the installer helper (`W3UaVo.cs`, `CrUaVo.cs`; for GTA IV a small delta applier) is embedded in the
  script as text and compiled on the fly with `Add-Type`; no binaries are shipped.
- GTA IV uses our own delta format (`UAD1`, raw Deflate with COPY/INSERT operations, SHA-1 of the result) generated by
  `gta-iv/manual-zip/tools/delta_make.py`, instead of HDiffPatch's `hpatchz.exe`.
- Data files (`ua_vo.bin`, deltas) are not stored here.

## How to build

Requirements: Windows, [Inno Setup 6](https://jrsoftware.org/isdl.php), PowerShell 5+; for The Witcher 3 also
.NET Framework 4 (`csc.exe` ships with Windows at `%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\`).

The data files (localized `.pak/.utoc/.ucas`, `ua_vo.bin`, `.srt`) are binary game assets and are not stored here.
For The Blood of Dawnwalker and STAR WARS Galactic Racer the exact same data files are also published on the mod pages
as a plain ZIP ("Manual install (ZIP - no installer)"), so they can be inspected without running anything.
Note: the installers are built with Inno Setup 6.5, which innoextract 1.9 cannot unpack yet; to see what an installer
writes, install it into an empty folder that contains the stub file checked by `IsGame()` in the `.iss`
(e.g. `Griffin\Content\Paks\pakchunk0-Windows.pak`) using `/VERYSILENT /DIR="<folder>"`.

Layout expected by the build scripts (each `make.ps1` lives in `<game>\installer\` in our working tree):

```
<game>\
  installer\   <- files from this repository's <game>\ folder
  build\installer-payload\   <- data files (see the [Files] section of the .iss)
```

Then run:

```powershell
powershell -ExecutionPolicy Bypass -File <game>\installer\make.ps1
```

`make.ps1` copies the data files into `build\installer-payload` (Witcher 3: compiles `W3UaVo.exe` with `csc.exe`) and
calls `ISCC.exe` on the `.iss`. The result is `build\<Name>-<version>-setup.exe`. You can also compile any `.iss`
directly in the Inno Setup IDE once `build\installer-payload` contains the files listed in its `[Files]` section.

## License

Installer scripts and `W3UaVo.cs`: MIT (see `LICENSE`). Game names and assets belong to their respective owners.
