#!/bin/bash
# Elle indirilen orijinal Samsung yazilimini (SamMobile vb.) acar ve kontrol eder.
# Kullanim: zip dosyasini firmware/ klasorune koy, sonra:  ./scripts/3_firmware_hazirla.sh
set -euo pipefail
cd "$(dirname "$0")/.."
FW="$(pwd)/firmware"

ZIP=$(ls -t "$FW"/*.zip 2>/dev/null | head -1 || true)
[ -z "$ZIP" ] && { echo "HATA: firmware/ klasorunde .zip yok. Indirdigin dosyayi oraya tasi."; exit 1; }
echo ">> Dosya: $(basename "$ZIP")  ($(du -h "$ZIP" | cut -f1))"

echo ">> Zip butunlugu kontrol ediliyor"
unzip -tq "$ZIP" || { echo "HATA: Zip bozuk ya da eksik indirilmis. Tekrar indir."; exit 1; }

AD=$(basename "$ZIP" .zip)
HEDEF="$FW/$AD"
mkdir -p "$HEDEF"
echo ">> Aciliyor -> firmware/$AD/"
unzip -o -q "$ZIP" -d "$HEDEF"

echo ">> Icerik:"
ls -lh "$HEDEF"
for on in AP_ BL_ CP_ CSC_ HOME_CSC_; do
  f=$(ls "$HEDEF"/${on}* 2>/dev/null | head -1 || true)
  if [ -n "$f" ]; then echo "   [var]   $on  $(basename "$f")"; else echo "   [YOK]   $on"; fi
done

# Modeli dosya adlarindan anla (T710 = Wi-Fi tablet 2, T715 = LTE tablet 1)
if ls "$HEDEF" | grep -q "T710"; then SURUM_B="T710XXU2DQI6"; BOLGE_B="TUR"; MODEL_B="SM-T710"
elif ls "$HEDEF" | grep -q "T715"; then SURUM_B="T715XXU2CRH1"; BOLGE_B="NEE"; MODEL_B="SM-T715"
else echo "   UYARI: dosya adlarinda T710/T715 yok — bu tabletlere ait olmayabilir!"; SURUM_B="?"; BOLGE_B="?"; MODEL_B="?"; fi
echo ">> Model: $MODEL_B  (beklenen surum $SURUM_B, bolge $BOLGE_B)"
ls "$HEDEF" | grep -q "$SURUM_B" && echo "   AP/BL surumu dogru." || echo "   UYARI: dosya adlarinda $SURUM_B yok (daha yeni/eski surum olabilir)."
ls "$HEDEF" | grep -q "$BOLGE_B" && echo "   Bolge ($BOLGE_B) dogru." || echo "   Not: CSC adinda $BOLGE_B yok (coklu-bolge CSC olabilir, genelde sorun degil)."

echo ">> Tar arsivleri test ediliyor (birkac dakika surebilir)"
for f in "$HEDEF"/*.tar.md5; do
  # Samsung .tar.md5: sonunda kendi md5'i yazili; tar'i dogrula
  tar -tf "$f" >/dev/null && echo "   ok  $(basename "$f")" || echo "   BOZUK  $(basename "$f")"
done

( cd "$HEDEF" && shasum -a 256 * > SHA256SUMS.txt )
echo ">> Bitti. Sagliklamalar firmware/$AD/SHA256SUMS.txt dosyasina yazildi."
echo "   Orijinal zip'i ($(basename "$ZIP")) yedek olarak saklayabilir ya da silebilirsin."
