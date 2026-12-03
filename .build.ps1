$Name = "SPT Limits"

$tes3conv = "..\..\..\tes3conv\tes3conv.exe"
& $tes3conv "$Name.json" "$Name.esp" -o

New-Item -ItemType Directory -Force "build" | Out-Null
if (Test-Path "build\$Name.zip") {
    Remove-Item "build\$Name.zip"
}

& "C:\Program Files\7-Zip\7z.exe" a -tzip "build\$Name.zip" "$Name.omwscripts" "$Name.esp" "README.md" -r "scripts\" "l10n\"
