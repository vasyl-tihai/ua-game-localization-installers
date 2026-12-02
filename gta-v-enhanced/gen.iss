[Files]
Source: "{#Payload}\patches\p00.hdiff"; DestDir: "{tmp}\ua"; Components: text; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p01.hdiff"; DestDir: "{tmp}\ua"; Components: text; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p02.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p03.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p04.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p05.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p06.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p07.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p08.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p09.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p10.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p11.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall
Source: "{#Payload}\patches\p12.hdiff"; DestDir: "{tmp}\ua"; Components: voice; Flags: ignoreversion nocompression deleteafterinstall

[Code]
procedure InitList;
begin
  Add('text', 'update\update.rpf', 'p00.hdiff', '3122239488', '3287297024', '50535d1109113f3a23923b8744db63dbc15ac9dd');
  Add('text', 'update\update2.rpf', 'p01.hdiff', '656195584', '699911680', 'dfb6b2bee3c15e4e777bf82f39de8a4b4f02eba1');
  Add('voice', 'x64\audio\sfx\CUTSCENE_MASTERED_ONLY.rpf', 'p02.hdiff', '668479488', '1317097984', '41b28adf6f4487787f370eca039f570ed64b8f6b');
  Add('voice', 'x64\audio\sfx\PROLOGUE.rpf', 'p03.hdiff', '20891648', '27316736', '09e805e8c016d1be42905a330fe172bf0c3ff548');
  Add('voice', 'x64\audio\sfx\STREAMS.rpf', 'p04.hdiff', '422133760', '446254080', '51eba544f694f7fff99e82cf8b9f622597cc0a63');
  Add('voice', 'x64\audio\sfx\SS_AC.rpf', 'p05.hdiff', '288010240', '587740672', '8d024c4d14a5e42e3efe0bb28e1da7f3fbc55eb9');
  Add('voice', 'x64\audio\sfx\SS_DE.rpf', 'p06.hdiff', '100837376', '209323008', 'a61fe4fc142f575609dba7cbd1f23c4a7a703d66');
  Add('voice', 'x64\audio\sfx\SS_FF.rpf', 'p07.hdiff', '497778688', '1048724992', '3a53f35090426c93e638e70a2f002c02e304c2e1');
  Add('voice', 'x64\audio\sfx\SS_GM.rpf', 'p08.hdiff', '265234432', '559205888', '9f3c38486751df3350565127c6387228a2937006');
  Add('voice', 'x64\audio\sfx\SS_NP.rpf', 'p09.hdiff', '144775168', '289210368', '45bb5fa104e8dd3a02705256fe2eaa93a320de53');
  Add('voice', 'x64\audio\sfx\SS_QR.rpf', 'p10.hdiff', '125306880', '257489920', 'b8abd7ba4a3f9af49a553722dcf466190dfc6583');
  Add('voice', 'x64\audio\sfx\SS_ST.rpf', 'p11.hdiff', '178001920', '365652480', '456fa6ccce0f16612798438297fb14bd8f9cbd0e');
  Add('voice', 'x64\audio\sfx\SS_UZ.rpf', 'p12.hdiff', '4855808', '10114048', '1fab6407d9321499928e3fa2a44036177598e94e');
end;
