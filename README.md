# Eski Tabletlere Yeni Hayat

Çekmecede duran eski Android tabletleri **güncel ve güvenli bir Android sürümüne** taşımak için
adım adım rehberler, betikler ve küçük düzeltme paketleri.
Amaç: resmi **YouTube** uygulamasının yeniden çalışması, tabletin hızlanması ve güncel güvenlik yamaları.

📖 **Adım adım anlatım (blog yazısı):** [Eski Tablete Android 13 Kurulumu: Galaxy Tab S2 Adım Adım Rehber](https://serdarguler.com/2026/eski-tablete-android-13-kurulumu/)

🎬 **Video:** [YouTube'da izle (58 sn)](https://youtu.be/BTVtZmMY2n4) · [Shorts](https://youtube.com/shorts/80P2Ju69NYc)

[![Eski Tablete Android 13 Kurulumu - video](https://img.youtube.com/vi/BTVtZmMY2n4/hqdefault.jpg)](https://youtu.be/BTVtZmMY2n4)

Tüm işlemler **bir Mac** ile yapıldı. Windows'a gerek yok. Kullanılan araçlar:
- `adb`: Google'ın resmi aracı.
- `Heimdall`: Samsung için açık kaynak yazma aracı.

> ⚠️ **Sorumluluk reddi:** Özel ROM kurmak cihazı tamamen siler ve garantiyi bitirir. Yanlış dosya
> tableti açılmaz hale getirebilir. Her adımı kendi sorumluluğunuzda uygulayın ve **önce yedek alın**.

## Cihazlar

| Cihaz | Kod adı | Önceki sürüm | Sonuç | Rehber |
|---|---|---|---|---|
| Samsung Galaxy Tab S2 8.0 Wi-Fi (SM-T710) | gts28wifi | Android 7.0 | **Android 13** (LineageOS 20) ✅ | [rehber](cihazlar/samsung-galaxy-tab-s2-sm-t710/README.md) |
| Samsung Galaxy Tab S2 8.0 LTE (SM-T715) | gts28ltexx | Android 7.0 | **Android 13** (LineageOS 20) ✅ | [rehber](cihazlar/samsung-galaxy-tab-s2-sm-t715/README.md) |
| General Mobile e-Tab 5 | etab5 | Android 6.0.1 (RR 5.7.4) | inceleniyor | [rehber](cihazlar/general-mobile-etab5/README.md) |

## Klasörler

| Klasör | İçerik |
|---|---|
| `cihazlar/<cihaz>/` | Her cihazın adım adım kurulum rehberi, dosya listesi ve karşılaşılan sorunlar |
| `scripts/` | Mac için betikler: yedek alma, orijinal yazılımı indirme ve doğrulama, Heimdall'ı derleme |
| `araclar/gapps_duzeltme/` | MindTheGapps'ın "Could not mount /mnt/system" hatasını çözen küçük paketin kaynağı |
| `blog/` | Projeyi anlatan blog yazısı |

## Bu depoda neler YOK (bilerek)

- ROM, TWRP ve Google paketi dosyaları. Lisans ve boyut nedeniyle konmadı; rehberlerde geliştiricilerin
  **resmi indirme adresleri ve doğrulama özetleri (SHA-256 / MD5)** var.
- Cihaz yedekleri. EFS/nvram bölümleri IMEI, Wi-Fi MAC gibi **cihaza özel kimlik bilgileri** içerir ve
  **asla paylaşılmamalıdır.**

## Genel akış (her cihaz için)

1. **Yedek:** Kişisel dosyalar, ardından bölüm imajları (EFS/nvram dahil). Hepsini özetle doğrulayın.
2. **Özel kurtarma (TWRP)** yazın ve doğrudan TWRP'ye girin.
3. TWRP içinden tam yedek alın.
4. **Temizleyin:** Dalvik, System, Data, Cache. İç depolama hariç.
5. Sırayla kurun: **ROM**, (gerekirse) **düzeltme paketi**, **Google paketi**.
6. İlk açılış 5–10 dakika sürer.
7. Hızlandırma: animasyonları 0.5x yapın, kullanılmayan Google uygulamalarını kapatın,
   `cmd package bg-dexopt-job` çalıştırın.
8. Güvenlik kontrolü: SELinux, root, açık portlar, ekran kilidi, şifreleme.

## Teşekkürler

Bu iş, eski cihazları yaşatan gönüllü geliştiriciler sayesinde mümkün:
- XDA'da **retiredtab**, **lpedia**, **metterschling**.
- **MindTheGapps** ekibi, **LineageOS** projesi.
- **Heimdall**'ı sürdüren **grimler**.
- **NewPipe** ekibi.

## Lisans

Betikler ve belgeler [MIT](LICENSE) lisanslıdır. Bağlantı verilen ROM, TWRP ve Google paketleri kendi lisanslarına tabidir.
