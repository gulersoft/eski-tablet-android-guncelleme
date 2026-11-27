#!/bin/zsh
# Heimdall'i (Samsung'a TWRP yazan acik kaynak arac) bu Mac'te derler.
# Homebrew'dan kaldirildigi icin bakimi suren surum kaynaktan derlenir:
#   https://git.sr.ht/~grimler/Heimdall
# Kullanim: ./scripts/4_heimdall_kur.sh
set -e
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
echo ">> Gerekli paketler (cmake, libusb, pkg-config)"
brew install cmake libusb pkg-config
SRC="$HOME/android-tools/heimdall-src"
rm -rf "$SRC"
echo ">> Kaynak indiriliyor"
git clone --depth 1 https://git.sr.ht/~grimler/Heimdall "$SRC"
echo ">> Derleniyor (1-3 dk)"
cmake -S "$SRC" -B "$SRC/build" -DDISABLE_FRONTEND=ON -DCMAKE_BUILD_TYPE=Release
cmake --build "$SRC/build" -j8
mkdir -p "$(dirname "$0")/../araclar"
cp "$SRC/build/bin/heimdall" "$(dirname "$0")/../araclar/heimdall"
echo ">> Bitti:"
"$(dirname "$0")/../araclar/heimdall" version
