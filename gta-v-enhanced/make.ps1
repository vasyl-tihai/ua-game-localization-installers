# Збирає інсталятор GTA V Enhanced: патчі HDiffPatch (оригінал <гра>\<шлях> → наш <гра>\mods\<шлях>) → C:\flgta\inst\payload → ISCC
# → build\GTAV-Enhanced-Ukrainian-<версія>-setup.exe (+ setup-*.bin). Файли гри в інсталятор не потрапляють — лише різниця.
# Джерело нових файлів — встановлений мод (<гра>\mods), він же перевірений у грі. Список — installer\files.txt.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$game = 'C:\Program Files (x86)\Steam\steamapps\common\Grand Theft Auto V Enhanced'
$hd = Join-Path $root '..\_спільне\hdiffpatch\bin\windows64'
$pay = 'C:\flgta\inst\payload'
New-Item -ItemType Directory -Force (Join-Path $pay 'patches') | Out-Null
Copy-Item (Join-Path $hd 'hpatchz.exe') $pay -Force
$files = @(); $code = @(); $i = 0
foreach ($l in Get-Content (Join-Path $PSScriptRoot 'files.txt') -Encoding UTF8) {
    if ($l -match '^\s*(;|$)') { continue }
    $comp, $rel = $l.Split('|')
    $old = Join-Path $game $rel; $new = Join-Path $game ('mods\' + $rel)
    $p = 'p{0:D2}.hdiff' -f $i
    $out = Join-Path $pay "patches\$p"
    if (-not (Test-Path $out) -or (Get-Item $out).LastWriteTime -lt (Get-Item $new).LastWriteTime) {
        & (Join-Path $hd 'hdiffz.exe') -f -s-64 -c-zstd-19 -p-8 $old $new $out | Out-Null
        if ($LASTEXITCODE) { throw "hdiffz: $rel" }
    }
    $os = (Get-Item $old).Length; $ns = (Get-Item $new).Length; $sha = (Get-FileHash $new -Algorithm SHA1).Hash.ToLower()
    "{0,-6} {1,-44} {2,14:N0} → {3,14:N0}  патч {4,14:N0}" -f $comp, $rel, $os, $ns, (Get-Item $out).Length
    $files += "Source: ""{#Payload}\patches\$p""; DestDir: ""{tmp}\ua""; Components: $comp; Flags: ignoreversion nocompression deleteafterinstall"
    $code += "  Add('$comp', '$rel', '$p', '$os', '$ns', '$sha');"
    $i++
}
$gen = @('[Files]') + $files + @('', '[Code]', 'procedure InitList;', 'begin') + $code + @('end;')
Set-Content (Join-Path $PSScriptRoot 'gen.iss') $gen -Encoding UTF8
$iscc = @("$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe", "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
          "$env:ProgramFiles\Inno Setup 6\ISCC.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) { throw 'Inno Setup 6 не встановлено' }
& $iscc (Join-Path $PSScriptRoot 'gtav-ua.iss')
if ($LASTEXITCODE) { throw 'ISCC' }
'MAKE_DONE'
