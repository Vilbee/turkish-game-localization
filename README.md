# Turkish Game Localization

A small quality checker for English-to-Turkish game translations. Run the sample with PowerShell 7 from this folder.

    ./check.ps1

Edit strings.json to add your own dialogue and menu labels. Each row needs a unique id, an English source (en) and a Turkish translation (tr). The checker reports empty translations and mismatched placeholders such as {player}, {0}, %s and %d. It exits with code 1 on errors.

## Türkçe çeviri örneği

“Welcome back, {player}!” → “Tekrar hoş geldin, {player}!”

Değişkenleri koruyun. Karakterin hitap biçimini ve metnin ekrana sığıp sığmadığını oyun içinde kontrol edin. Örnek metinler bu proje için yazılmıştır.
