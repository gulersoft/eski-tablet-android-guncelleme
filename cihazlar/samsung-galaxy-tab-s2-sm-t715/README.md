# Samsung Galaxy Tab S2 8.0 LTE (SM-T715): Android 13

| | |
|---|---|
| Kod adı | `gts28ltexx` |
| İşlemci | Exynos 5433, 32-bit (armeabi-v7a) |
| Samsung'un son yazılımı | Android 7.0 (T715XXU2CRH1) |
| Kurulan | **LineageOS 20 (Android 13)**, güvenlik yaması 2026-11-01 |
| Durum | ✅ Google Play, Wi-Fi ve Google hesabı çalışıyor |

## Dosyalar

| Dosya | Kaynak | SHA-256 |
|---|---|---|
| `lineage-20.0-20261115-UNOFFICIAL-gts28ltexx.zip` | https://sourceforge.net/projects/los4sgt/files/los20/ | `fb9d3d28f757d6e4cec168e700ded962d2a4c8912f8e3f7ccf9710ada91c3445` |
| `twrp-3.6.1_9-0-gts28ltexx.img` (resmi) | https://twrp.me/samsung/samsunggalaxytabs280ltexx2015.html | `7739441559d18690eb7949e0baae3ac5e1b967bdf77d0a5ac4890be39683a88e` |
| `MindTheGapps-13.0.0-arm-20231025_200806.zip` | https://github.com/MindTheGapps | `9f0c3663872488acf98eb3dd548ed53a584f119161192dcd20f904b4cd05a37e` |

ROM konusu (XDA): https://xdaforums.com/t/unofficial-rom-beta-lineageos-20-for-sm-t715-november-15-2026.4606053/

> ⚠️ **SM-T710 dosyalarını kullanmayın.** ROM zip'i kod adını kontrol edip yanlış modelde kurulumu reddeder, ama TWRP bu kontrolü yapmaz.

## Bu cihazın farkı: TWRP'de USB çalışmıyor

Resmi TWRP 3.6.1_9'da **adb, MTP ve sideload'un hiçbiri** çalışmadı. Bu yüzden kurulum tamamen TWRP ekranından yapıldı:

1. `adb reboot download`, ardından `heimdall flash --RECOVERY twrp-3.6.1_9-0-gts28ltexx.img --no-reboot`.
2. Tuş kombinasyonuyla TWRP'ye girin. Yöntem [SM-T710 rehberindeki](../samsung-galaxy-tab-s2-sm-t710/README.md) ile aynı.
3. **TWRP → Yedekle:** Boot, System, Data, EFS, Modem, Modem-CDMA ve m9kefs1-3'ü seçip yedek alın.
4. Tableti **normal açın**, eski Android'e dönersiniz. adb ile:
   - Yedeği Mac'e çekin: `adb pull /sdcard/TWRP`. Sonra `.sha2` dosyalarıyla doğrulayın.
   - Üç zip'i tablete gönderin. Kurulum sırasıyla adlandırın: `1_android13.zip`, `2_duzeltme.zip`, `3_google.zip`.
5. Samsung TWRP'yi sildiği için **TWRP'yi yeniden yazın** ve yeniden TWRP'ye girin.
6. **Temizle → Gelişmiş:** Dalvik, System, Data ve Cache'i seçin. **İç depolamayı seçmeyin**, zip'ler orada.
7. **Yükle:** Üç zip'i sırayla kuyruğa ekleyip tek seferde kurun. Ekranda şunları görmelisiniz:
   - `script succeeded`
   - `Duzeltme tamam: system -> /dev/block/mmcblk0p19`
   - MindTheGapps için `Done!`
8. **Sistemi Yeniden Başlat.** İlk açılış 5–10 dakika sürer.

Bu tablette /data şifreli değildi, o yüzden "Format Data" gerekmedi.

## Güvenlik taraması sonucu

| Kontrol | Sonuç |
|---|---|
| SELinux | Enforcing ✅ |
| Verified boot | green ✅ |
| Root / su | yok ✅ |
| Açık port | yok ✅ |
| Depolama şifreleme | **desteklenmiyor** ⚠️ Ekran kilidi PIN'i şart |
