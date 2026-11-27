#!/bin/bash
# Orijinal Samsung yazilimini (fabrika firmware) Samsung'un kendi sunucusundan indirir.
# Arac: samloader (acik kaynak, https://github.com/martinetd/samloader)
#
# Kullanim:  ./scripts/2_firmware_indir.sh        (tablet USB ile bagliyken IMEI otomatik okunur)
#       ya da: ./scripts/2_firmware_indir.sh <IMEI>
#   IMEI: Tablette Ayarlar -> Tablet hakkinda -> Durum -> IMEI  (ya da *#06#)
#   Samsung sunucusu artik indirme icin gecerli bir IMEI istiyor; IMEI sadece
#   Samsung'a gonderilir, hicbir dosyaya kaydedilmez.
set -euo pipefail
cd "$(dirname "$0")/.."
PROJE="$(pwd)"

MODEL="SM-T715"
BOLGE="NEE"                  # tablet 1'in bolge kodu (ro.csc.sales_code)
BEKLENEN="T715XXU2CRH1"      # tablet 1'deki yazilim surumu

IMEI="${1:-}"
if [ -z "$IMEI" ]; then
  # IMEI verilmediyse USB ile bagli tabletten oku (USB hata ayiklama acik olmali)
  ADB="$PROJE/araclar/platform-tools/adb"
  IMEI=$("$ADB" shell service call iphonesubinfo 1 2>/dev/null | tr -d '\r' \
         | grep -oE "'[^']*'" | tr -d "'. \n" || true)
  [ -n "$IMEI" ] && echo ">> IMEI tabletten okundu: ${IMEI:0:4}*********${IMEI: -2}"
fi
if ! [[ "$IMEI" =~ ^[0-9]{15}$ ]]; then
  echo "HATA: IMEI 15 haneli bir sayi olmali (girilen: '$IMEI')."
  echo "Kullanim: $0 <IMEI>   (Tablet: Ayarlar > Tablet hakkinda > Durum > IMEI)"; exit 1
fi

VENV="$PROJE/araclar/samloader-venv"
# Not: klasor yolunda bosluk oldugu icin venv'in 'samloader' komutu calismaz;
# bu yuzden araci her zaman 'python -m samloader' ile cagiriyoruz.
if ! "$VENV/bin/python" -c "import samloader" 2>/dev/null; then
  echo ">> samloader kuruluyor (tek seferlik)"
  python3 -m venv "$VENV"
  "$VENV/bin/python" -m pip -q install "git+https://github.com/martinetd/samloader.git"
fi
SL() { "$VENV/bin/python" -m samloader "$@"; }

# Tam surum = PDA/CSC/CP/PDA. Samsung bu eski model icin "son surum" sorgusunu
# kapatmis (403), o yuzden surumu tabletin kendisinden aliyoruz.
ADB="$PROJE/araclar/platform-tools/adb"
p() { "$ADB" shell getprop "$1" 2>/dev/null | tr -d '\r' || true; }
PDA=$(p ro.build.PDA); CSCV=$(p ril.official_cscver); CP=$(p gsm.version.baseband)
if [ -n "$PDA" ] && [ -n "$CSCV" ]; then
  BOLGE=$(p ro.csc.sales_code)
  SURUM="$PDA/$CSCV/${CP:-$PDA}/$PDA"
  echo ">> Surum tabletten okundu: $SURUM (bolge $BOLGE)"
else
  SURUM="T715XXU2CRH1/T715NEE2CRH1/T715XXU2CRH1/T715XXU2CRH1"   # tablet 1'in surumu
  echo ">> Tablet okunamadi, kayitli surum kullaniliyor: $SURUM"
fi

HEDEF="$PROJE/firmware/${MODEL}_${BOLGE}_${SURUM//\//_}"
mkdir -p "$HEDEF"
echo ">> Indiriliyor -> $HEDEF  (1,5-2 GB, internet hizina gore 5-30 dk)"
SL -m "$MODEL" -r "$BOLGE" -i "$IMEI" download -v "$SURUM" -O "$HEDEF"

ENC=$(ls "$HEDEF"/*.enc* | head -1)
echo ">> Sifre cozuluyor"
SL -m "$MODEL" -r "$BOLGE" -i "$IMEI" decrypt -v "$SURUM" -i "$ENC" -o "$HEDEF/firmware.zip"
rm -f "$ENC"

echo ">> Aciliyor"
( cd "$HEDEF" && unzip -o -q firmware.zip && rm -f firmware.zip && shasum -a 256 * > SHA256SUMS.txt )
ls -lh "$HEDEF"
echo ">> Bitti. Icinde AP_, BL_, CP_, CSC_ / HOME_CSC_ dosyalari olmali."
echo "   CSC_  = fabrika ayarlarina dondurur (satis icin bu)."
echo "   HOME_CSC_ = verileri silmeden yazilimi yeniler."
