# General Mobile e-Tab 5: durum ve seçenekler

| | |
|---|---|
| Kod adı | `etab5` |
| İşlemci | MediaTek MT8392 (platform MT6592), 32-bit (armeabi-v7a) |
| RAM / depolama | 2 GB / 32 GB |
| Ekran | 1920×1200 |
| Fabrika yazılımı | Android 4.4 / 5.1 (General Mobile resmi güncelleme vermedi) |
| Bizdeki | Resurrection Remix 5.7.4 (Android 6.0.1, güvenlik yaması 2016-10), userdebug, root'lu adb |

## Bu cihazın Samsung'lardan farkı

- **MediaTek** işlemcisi var, bu yüzden Heimdall ve Odin kullanılmıyor. Kurulum için TWRP ya da **SP Flash Tool** gerekiyor.
- Resmi LineageOS veya resmi TWRP desteği **yok**. Tüm ROM'lar Türk forumlarındaki (turkdevs) gönüllü port'lar.
- Bölümler `/proc/dumchar_info` dosyasında tanımlı. Eski MTK düzeninde `boot`, `recovery`, `nvram` gibi bölümlerin ayrı `mmcblk0pN` aygıtı yok;
  hepsi `mmcblk0` üzerinde belirli adreslerde duruyor.

## Yedek (alınan)

```bash
adb root
# preloader
adb exec-out "dd if=/dev/block/mmcblk0boot0 bs=1048576" > preloader_boot0.img
# kullanıcı verisinden önceki her şey: mbr, nvram, protect_f/s, seccfg, uboot, boot, recovery, logo, system, cache
adb exec-out "dd if=/dev/block/mmcblk0 bs=1048576 count=1616" > mmcblk0_ilk1616MB.img
```

`usrdata` bölümü 0x65000000 adresinde başlıyor; 1616 MB bu adrese kadar olan alanın tamamı.
**nvram** Wi-Fi MAC adresini ve kalibrasyon verilerini tutar. Kaybolursa Wi-Fi bozulabilir, bu yüzden en önemli yedek budur.

## ROM seçenekleri (2026-11 itibarıyla)

| ROM | Android | Durum | Bilinen sorunlar |
|---|---|---|---|
| MetaFoldUI (LineageOS 16 tabanlı) | 9 | 10 Kasım 2026 yayınlandı, çok yeni | Bir kullanıcıda açılmadı, TWRP'de dokunmatik sorunu var |
| crDroid v3.8.5 | 7.1 | "en stabil Nougat" olarak paylaşılmış | Nadiren beyaz ekran |
| LineageOS 14.1 (beta, MT6572 port) | 7.1.2 | 2017, beta | Kamera ve ses kaydı çalışmıyor |
| Resurrection Remix 5.7.4 (**mevcut**) | 6.0.1 | çalışıyor | Güvenlik yaması çok eski |

Kaynak forum: https://forum.turkdevs.com/forum/general-mobile-etab-5-genel.167/
Bu forumdaki indirme bağlantıları **üye girişi olmadan görünmüyor** ve hiçbir dosya için doğrulama özeti (checksum) yayınlanmamış.

> **YouTube notu:** Resmi YouTube uygulaması artık Android 7.1'de çalışmıyor.
> Android 9 ROM'u açılsa bile YouTube'un bu sürümü ne kadar destekleyeceği belirsiz.
> Bu tablet için en sağlam video çözümü **NewPipe** (Android 5+).

## Sonuç: hangi ROM?

Forumdaki kullanıcı raporları karşılaştırıldı (2026-11). **En kararlı seçenek RR 5.7.4 (Android 6.0.1).**
Kamera ve video çalışıyor; geliştiriciye göre yalnızca VPN sorunlu. Daha yeni seçeneklerin durumu:

- **Android 7.1 ROM'ları:** Ya kamera ve ses kaydı yok (RR 5.8.4, LOS 14.1) ya da indirme bağlantısı ölü (crDroid).
- **Android 9 ROM'u:** Henüz olgun değil.
- **YouTube:** Android 7.1, resmi YouTube uygulamasını zaten çalıştırmadığı için yükseltmenin bu açıdan da faydası yok.

Önerilen ayarlar:
```bash
for k in window_animation_scale transition_animation_scale animator_duration_scale; do adb shell settings put global $k 0.5; done
adb install NewPipe.apk
adb shell settings put secure install_non_market_apps 0   # bilinmeyen kaynakları kapat
```
Bundan sonra **ekran kilidi PIN'i** koyun ve **USB hata ayıklamayı kapatın**. ROM userdebug olduğu için açık bırakılan adb, root erişimi verir.
