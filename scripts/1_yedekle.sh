#!/bin/bash
# Samsung Galaxy Tab S2 (SM-T715) - orijinal durum yedegi (root gerektirmez)
# Kullanim:  ./scripts/1_yedekle.sh
# Tablet USB ile bagli ve "USB hata ayiklama" acik olmali.
set -u
cd "$(dirname "$0")/.."
PROJE="$(pwd)"
ADB="$PROJE/araclar/platform-tools/adb"

"$ADB" start-server >/dev/null 2>&1
SERI=$("$ADB" get-serialno 2>/dev/null | tr -d '\r')
if [ -z "$SERI" ] || [ "$SERI" = "unknown" ]; then
  echo "HATA: Tablet bulunamadi. Kabloyu ve USB hata ayiklama iznini kontrol edin."; exit 1
fi
MODEL=$("$ADB" shell getprop ro.product.model | tr -d '\r')
TARIH=$(date +%Y-%m-%d_%H%M)
HEDEF="$PROJE/tabletler/${MODEL}_${SERI}/yedek_${TARIH}"
mkdir -p "$HEDEF"/{bilgi,dosyalar,uygulamalar}
echo ">> Yedek klasoru: $HEDEF"

# 1) Cihaz ve yazilim bilgisi (orijinal firmware'i bulmak icin gerekli)
echo ">> Cihaz bilgileri kaydediliyor"
"$ADB" shell getprop | tr -d '\r' > "$HEDEF/bilgi/getprop.txt"
{
  for p in ro.product.model ro.product.name ro.product.device ro.serialno ro.build.display.id \
           ro.build.PDA ro.bootloader ro.csc.sales_code ro.csc.country_code ril.official_cscver \
           ro.build.version.release ro.build.version.security_patch ro.build.fingerprint; do
    echo "$p=$("$ADB" shell getprop $p | tr -d '\r')"
  done
} > "$HEDEF/bilgi/ozet.txt"
"$ADB" shell pm list packages -f | tr -d '\r' | sort > "$HEDEF/bilgi/tum_paketler.txt"
"$ADB" shell pm list packages -3 | tr -d '\r' | sort > "$HEDEF/bilgi/kullanici_uygulamalari.txt"
"$ADB" shell pm list packages -d | tr -d '\r' | sort > "$HEDEF/bilgi/devre_disi_paketler.txt"
for ns in system secure global; do
  "$ADB" shell settings list $ns | tr -d '\r' > "$HEDEF/bilgi/ayarlar_$ns.txt"
done
"$ADB" shell dumpsys account 2>/dev/null | grep -E "Account \{" | tr -d '\r' > "$HEDEF/bilgi/hesaplar.txt"
"$ADB" shell df -h | tr -d '\r' > "$HEDEF/bilgi/depolama.txt"

# 2) Dahili depolamadaki kisisel dosyalar (foto, video, indirilenler...)
echo ">> Kisisel dosyalar kopyalaniyor (/sdcard)"
"$ADB" pull /sdcard/ "$HEDEF/dosyalar/" 2>&1 | tail -1

# 3) Sonradan yuklenen uygulamalarin APK dosyalari
echo ">> Kullanici uygulamalari (APK) kopyalaniyor"
sed 's/^package://' "$HEDEF/bilgi/kullanici_uygulamalari.txt" | while read -r pkg; do
  # </dev/null: adb'nin dongunun girdisini yutmasini engeller
  yol=$("$ADB" shell pm path "$pkg" </dev/null | head -1 | tr -d '\r' | sed 's/^package://')
  [ -n "$yol" ] && "$ADB" pull "$yol" "$HEDEF/uygulamalar/${pkg}.apk" </dev/null >/dev/null 2>&1 && echo "   $pkg"
done

# 4) Uygulama verileri + ayarlar (Android'in kendi yedegi). Tablet ekraninda onay ister!
echo ""
echo ">> SIMDI TABLET EKRANINA BAKIN: 'Tam yedekleme' ekrani acilacak."
echo "   Sifre alanini BOS birakip sag alttaki 'VERILERIMI YEDEKLE' dugmesine basin."
"$ADB" backup -apk -shared -all -system -f "$HEDEF/tam_yedek.ab"
ls -lh "$HEDEF/tam_yedek.ab" 2>/dev/null

# 5) Butunluk kontrolu icin ozet
( cd "$HEDEF" && find . -type f ! -name SHA256SUMS.txt -exec shasum -a 256 {} + > SHA256SUMS.txt )
echo ""
echo ">> Bitti. Toplam boyut: $(du -sh "$HEDEF" | cut -f1)"
