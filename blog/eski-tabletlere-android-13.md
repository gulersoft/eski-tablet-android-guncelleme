---
baslik: "Çekmecedeki Eski Tabletlere Android 13 Kurdum: YouTube Yeniden Çalışıyor"
ozet: "Samsung'un 2017'de güncellemeyi bıraktığı iki Galaxy Tab S2'yi, yalnızca bir Mac ve açık kaynak araçlarla Android 13'e taşıdım. Adım adım rehber, karşılaştığım hatalar ve çözümleri."
etiketler: [Android, LineageOS, Samsung, Galaxy Tab S2, TWRP, Mac, açık kaynak]
tarih: 2026-11-27
yazar: Serdar Güler
---

# Çekmecedeki Eski Tabletlere Android 13 Kurdum

Evde iki tane **Samsung Galaxy Tab S2 8.0** vardı. Biri Wi-Fi'li (SM-T710), diğeri SIM kartlı (SM-T715).
Ekranları hâlâ çok güzeldi. Ama Samsung'un verdiği son sürüm **Android 7.0**'dı. Son güvenlik yaması 2018'den kalmaydı
ve en önemlisi **YouTube uygulaması artık açılmıyordu.**

Atmaya kıyamadım. Bir akşamda ikisini de **Android 13**'e taşıdım. Kasım 2026 güvenlik yamasıyla
çalışıyorlar ve YouTube yeniden açılıyor.

## Neye ihtiyacınız var?

- Bir **Mac**. Windows ve Odin gerekmiyor.
- Bir **veri kablosu**. Yalnızca şarj eden kablolar işe yaramıyor; bunu bizzat yaşadım.
- Açık kaynak araçlar:
  - **adb**: Google'ın resmi aracı.
  - **Heimdall**: Samsung'a dosya yazan araç. Homebrew'dan kaldırılmış, kaynak koddan derledim. Betiği GitHub'da.
- Gönüllü geliştiricilerin hazırladığı **LineageOS 20** sürümleri ve **MindTheGapps** (Google Play paketi).

## Önce yedek, sonra her şey

Kurulum tableti tamamen siliyor. Ben üç katmanlı yedek aldım:

1. **Kişisel dosyalar:** fotoğraflar, indirilenler ve uygulama listesi.
2. **Bölüm imajları:** özellikle **EFS**. Burada IMEI gibi cihaza özel bilgiler duruyor; kaybolursa geri getirmek çok zor.
3. **TWRP yedeği:** her dosyayı özetiyle (md5 / sha256) doğruladım.

> Bu yedekleri **asla internette paylaşmayın.** Cihazınızın kimlik bilgileri içlerinde.

## Kurulumun özeti

1. Geliştirici seçeneklerinden **OEM kilit açma** ve **USB hata ayıklama**'yı açın. Google hesabını kaldırın.
2. `adb reboot download` ile tablet indirme moduna geçer.
3. Heimdall ile **TWRP** yazılır: `heimdall flash --RECOVERY twrp.img --no-reboot`
4. **En kritik an:** Samsung, tablet normal açılırsa TWRP'yi siliyor. Bunu önlemek için:
   - **Home + Ses Kısma + Güç**'e basılı tutun.
   - Ekran karardığı anda Ses Kısma'yı bırakıp **Ses Açma**'ya geçin.
5. TWRP'de temizleyin: Dalvik, System, Data, Cache.
6. Sırayla kurun: **LineageOS 20**, ardından **MindTheGapps (arm)**.
7. Yeniden başlatın. İlk açılış 5–10 dakika sürüyor, sabırlı olun.

## Karşılaştığım sorunlar ve çözümleri

**"Could not mount /mnt/system" (Google paketi kurulmuyor):**
MindTheGapps, bu tablette bulunmayan bir yolu (`/dev/block/bootdevice/by-name/system`) arıyor.
Bir satırlık bir bağlantıyla çözülüyor. adb'nin çalışmadığı durumlar için bunu otomatik yapan
küçük bir düzeltme paketi hazırladım ve GitHub'a koydum.

**TWRP'de USB hiç çalışmadı (SM-T715):**
Resmi TWRP 3.6.1'de adb, MTP ve sideload'un hiçbiri çalışmadı. Çözüm:
- Dosyaları önce eski Android açıkken tablete kopyaladım.
- Yedeği de TWRP ekranından alıp Android'e dönünce Mac'e çektim.
- Kurulumu tamamen TWRP ekranından, üç dosyayı tek kuyrukta vererek yaptım.

**Tablet hiç görünmüyordu:**
Sorun ne yazılımdaydı ne de tablette. Kabloyu Mac'in başka bir USB girişine takınca düzeldi.

## Daha hızlı olması için

- Animasyonları 0.5x yaptım. Açılış ve geçişler belirgin şekilde hızlandı.
- **Google uygulamasını** (yaklaşık 220 MB bellek yiyor) ve **Gemini**'yi kapattım. 2–3 GB RAM'li bir tablette fark ediliyor.
- `cmd package bg-dexopt-job` ile uygulamaları önceden derledim.
- Play Store'da otomatik güncellemeyi **yalnızca Wi-Fi** yaptım.
- Reklamsız video izlemek için **NewPipe** kurdum.

## Güvenlik kontrolü

Kurulumdan sonra tabletleri taradım:
- ✅ SELinux açık, sistem bütünlüğü yeşil.
- ✅ Root yok, dışarıya açık bağlantı noktası yok.
- ⚠️ SM-T715'te **depolama şifrelemesi desteklenmiyor.** Bu yüzden **ekran kilidi PIN'i şart**, hassas veriyi tablette tutmayın.
- ⚠️ İş bitince **USB hata ayıklamayı kapatmayı** unutmayın.

## Sonuç

İki tablet de çöpe gitmek yerine çocuklar için video, mutfak için tarif ekranı ya da yatak başı
okuma cihazı olarak yeniden işe yarıyor. Elektronik atık da azalmış oluyor.

Tüm betikler, cihaz cihaz rehberler, dosyaların doğrulama özetleri ve düzeltme paketi GitHub'da:
**https://github.com/gulersoft/eski-tablet-android-guncelleme**

Bu iş, eski cihazları yaşatan gönüllü geliştiriciler sayesinde mümkün oldu. Hepsine teşekkürler:
- XDA'dan **retiredtab**, **lpedia**, **metterschling**.
- **LineageOS** ve **MindTheGapps** ekipleri.
- Heimdall'ı sürdüren **grimler**.

*Uyarı: Özel ROM kurmak garantiyi bitirir ve yanlış dosya cihazı açılmaz hale getirebilir.
Her adımı kendi sorumluluğunuzda, önce yedek alarak uygulayın.*
