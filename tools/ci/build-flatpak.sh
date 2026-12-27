#!/bin/bash
# PersonalDepth_pi - compilation pour l'OpenCPN Flatpak de Flathub (GitHub Actions)
# Usage : tools/ci/build-flatpak.sh <version d'exécution> [pré-version]
#         (depuis la racine du dépôt)
# ex.   : tools/ci/build-flatpak.sh 25.08 beta.4
#
# La compilation se fait dans le bac à sable de l'application installée
# (flatpak run --devel) : wxWidgets est celui d'OpenCPN (/app), le
# compilateur celui du SDK de sa version d'exécution. Si l'application passe
# à une autre version que celle demandée, le script s'arrête : le paquet ne
# change pas de cible sans qu'on le décide.
# Architecture : celle de la machine (x86_64 ou aarch64).
set -euo pipefail
runtime=${1:?usage: build-flatpak.sh <version d\'exécution> [pré-version]}
pre=${2:-}
app=org.opencpn.OpenCPN

if [ ! -e /.flatpak-info ]; then  # hors du bac à sable : préparation
  if ! command -v flatpak >/dev/null; then
    sudo apt-get update -q
    sudo apt-get install -y -q flatpak
  fi
  flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  flatpak install --user -y --noninteractive flathub "$app"
  sdk=$(flatpak info --user --show-sdk "$app")  # org.freedesktop.Sdk/<arch>/<version>
  if [ "${sdk##*/}" != "$runtime" ]; then
    echo "L'OpenCPN de Flathub utilise la version d'exécution ${sdk##*/}, pas $runtime." >&2
    echo "Vérifier la compilation, puis changer 'runtime' dans la ligne flatpak du workflow." >&2
    exit 1
  fi
  flatpak install --user -y --noninteractive flathub "$sdk"
  flatpak info --user "$app"
  # réseau : CMake télécharge opencpn-libs
  exec flatpak run --user --devel --share=network --filesystem="$PWD" \
    --command=bash "$app" "$PWD/tools/ci/build-flatpak.sh" "$runtime" "$pre"
fi

arch=$(uname -m)
echo "wxWidgets $(/app/bin/wx-config --version), flatpak $arch $runtime"
# sans CMAKE_SKIP_RPATH, la bibliothèque du paquet garderait un RPATH /app/lib
cmake -S . -B build-flatpak -DCMAKE_BUILD_TYPE=Release -DPD_WITH_GDAL=OFF \
  -DPD_TARGET="flatpak-$arch" -DPD_TARGET_VERSION="$runtime" -DPD_TARGET_ARCH="$arch" \
  -DPD_PRE="$pre" -DwxWidgets_CONFIG_EXECUTABLE=/app/bin/wx-config -DCMAKE_SKIP_RPATH=ON
cmake --build build-flatpak -j"$(nproc)"
(cd build-flatpak && ctest --output-on-failure)
cmake --build build-flatpak --target pd-package
ls -l dist

# vérification du paquet : ni RPATH ni RUNPATH
tmp=$(mktemp -d)
tar -xzf dist/PersonalDepth-*_flatpak-"$arch-$runtime-$arch".tar.gz -C "$tmp"
dyn=$(readelf -d "$tmp"/*/lib/opencpn/libPersonalDepth_pi.so)
rm -rf "$tmp"
if grep -E '\((RPATH|RUNPATH)\)' <<<"$dyn"; then
  echo "RPATH ou RUNPATH dans la bibliothèque du paquet" >&2
  exit 1
fi
echo "Paquet sans RPATH ni RUNPATH"
