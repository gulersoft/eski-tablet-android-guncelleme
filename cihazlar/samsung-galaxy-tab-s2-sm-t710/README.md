# Samsung Galaxy Tab S2 8.0 Wi-Fi (SM-T710): Android 13

| | |
|---|---|
| Kod adı | `gts28wifi` |
| İşlemci | Exynos 5433, 32-bit (armeabi-v7a) |
| Samsung'un son yazılımı | Android 7.0 (T710XXU2DQI6) |
| Kurulan | **LineageOS 20 (Android 13)**, güvenlik yaması 2026-11-01 |
| Durum | ✅ Google Play, resmi YouTube, Wi-Fi, ses ve kamera çalışıyor |

## Dosyalar

| Dosya | Kaynak | SHA-256 |
|---|---|---|
| `lineage-20.0-20261109-UNOFFICIAL-gts28wifi.zip` | https://sourceforge.net/projects/lpedia-sf/files/gts28wifi-20/ | `ea2615523116f56944eefedfe361756e7e97b1413ed2636d823a41a965d12d83` |
| `TWRP_3.5.2_9_SM-T710_20210719_Unofficial.img` | https://sourceforge.net/projects/retiredtab/files/SM-T710/TWRP/ | `e920dd06f262c6a6412d23a648b8e47f13657fa4930b96b7e9a7cc5111b4cb68` |
| `MindTheGapps-13.0.0-arm-20231025_200806.zip` | https://github.com/MindTheGapps | `9f0c3663872488acf98eb3dd548ed53a584f119161192dcd20f904b4cd05a37e` |

ROM konusu (XDA): https://xdaforums.com/t/unofficial-rom-alpha-lineageos-20-for-sm-t710-nov-9-2026.4600533/

> Geliştirici bu ROM için **kendi TWRP 3.5.2_9 sürümünü** zorunlu tutuyor. Başka TWRP kullanmayın.
> İşlemci 32-bit olduğu için Google paketinin **`arm`** sürümü gerekir; `arm64` olmaz.

## Ön hazırlık

1. Ayarlar → Tablet hakkında → Yazılım bilgileri → **Yapı numarası**'na 7 kez dokunun.
2. Geliştirici seçenekleri → **OEM kilit açma** ve **USB hata ayıklama**'yı açın.
3. Google hesabını kaldırın. Bu, silme sonrası "cihaz koruması" kilidini önler.
4. Şarj en az %60 olsun.
5. Yedek alın: `scripts/1_yedekle.sh`. Mümkünse Samsung'un orijinal yazılımını da saklayın: `scripts/2_firmware_indir.sh`.

## Kurulum (Mac + Heimdall)

```bash
./scripts/4_heimdall_kur.sh              # Heimdall'ı bir kez derler
adb reboot download                      # indirme moduna geçer
./araclar/heimdall flash --RECOVERY TWRP_3.5.2_9_SM-T710_20210719_Unofficial.img --no-reboot
```

**Kritik adım:** Samsung, normal açılışta TWRP'yi siler. Bu yüzden indirme modundan doğrudan TWRP'ye geçin:
1. **Home + Ses Kısma + Güç** tuşlarına basılı tutun.
2. Ekran karardığı **anda** Ses Kısma'yı bırakıp **Ses Açma**'ya basın.
3. TWRP logosu gelince tuşları bırakın.

Bu TWRP'de adb çalışır. Kurulum komut satırından yapılabilir:

```bash
# Ham bölüm yedeği (EFS dahil). Toybox'ta sha256sum yok, md5sum kullanın; glob yerine tam yol yazın
adb exec-out "dd if=/dev/block/mmcblk0p3" > EFS.img        # örnek, bölüm numaralarını önce kontrol edin

adb shell twrp wipe dalvik ; adb shell twrp wipe cache ; adb shell twrp wipe system
adb shell twrp format data                                 # şifreli /data için gerekli
adb push lineage-20.0-...zip /sdcard/ && adb shell twrp install /sdcard/lineage-20.0-...zip
```

### MindTheGapps "Could not mount /mnt/system" hatası

Kurulum betiği `/dev/block/bootdevice/by-name/system` yolunu arıyor ama bu cihazda o yol yok.
Çözüm, yalnızca RAM'de bir bağlantı oluşturmaktır; kalıcı bir değişiklik yapmaz:

```bash
adb shell 'mkdir -p /dev/block/bootdevice/by-name && ln -sf /dev/block/mmcblk0p19 /dev/block/bootdevice/by-name/system'
adb shell twrp install /sdcard/MindTheGapps-13.0.0-arm-20231025_200806.zip
```

adb yoksa aynı işi [`araclar/gapps_duzeltme`](../../araclar/gapps_duzeltme) paketi yapar. Bu paket ROM'dan sonra, Google paketinden önce kurulur.

## Hızlandırma

```bash
for k in window_animation_scale transition_animation_scale animator_duration_scale; do adb shell settings put global $k 0.5; done
adb shell pm disable-user --user 0 com.google.android.googlequicksearchbox   # Google uygulaması (~220 MB RAM)
adb shell pm disable-user --user 0 com.google.android.apps.bard              # Gemini (varsa)
adb shell cmd package bg-dexopt-job                                          # 5-7 dk sürer
```
Ayrıca Play Store'da otomatik güncellemeyi **yalnızca Wi-Fi** yapın. Reklamsız video izlemek için **NewPipe** iyi bir seçenektir.
