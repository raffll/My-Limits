$Name = "SPT Limits"

$tes3conv = "..\..\..\tes3conv\tes3conv.exe"
& $tes3conv "$Name.json" "$Name.esp" -o

if (Test-Path "build") { Remove-Item "build\*" -Recurse -Force }
New-Item -ItemType Directory -Force "build" | Out-Null

attrib -R "scripts" /D
attrib -R "scripts\*" /S /D
attrib -R "l10n" /D
attrib -R "l10n\*" /S /D

& "C:\Program Files\7-Zip\7z.exe" a -tzip "build\$Name.zip" "$Name.omwscripts" "$Name.esp" "README.md" -r "scripts\" "l10n\"
