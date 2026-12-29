# Build guide for all platforms of PersonalDepth_pi

## 1. What this is

This guide describes how every package of the plugin is built, and what was tested. It was added to this repository by a pull request in December 2026, together with changes to the build. In this guide, "that pull request" means the pull request that added this file. Besides this guide it changed `.github/workflows/build.yml` and added `tools/ci/build-flatpak.sh`. Nothing in `src/` was changed. `CMakeLists.txt` and `tools/ci/build-linux.sh` were not changed either. The state of `main` before that pull request is commit `688459d8`.

The results are those of 27 and 28 December 2026 (UTC). Statements about other projects (versions in Debian, Ubuntu and Flathub, GitHub runners) are also from these days. They can change.

The test runs linked in this guide are in the contributor's fork, [sea4friends/PersonalDepth_pi](https://github.com/sea4friends/PersonalDepth_pi). The 13 Linux, Flatpak and Windows packages in the tables, their hashes and their load results come from [build run 52179468835](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52179468835) and [load test run 52184951668](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52184951668). After that build run only the macOS job was changed. The macOS results come from [run 52194452511](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52194452511), a separate test build (section 6). The Windows load test ran outside GitHub. Some findings in section 5 come from earlier tests at `688459d8`.

### What was tested, in short

| Platform | Builds | Installs | Loads | Draws | Tested in |
|---|---|---|---|---|---|
| Ubuntu 24.04 x86_64, arm64 | yes | yes | yes | yes | OpenCPN 5.14.2, Ubuntu 24.04 container |
| Ubuntu 26.04 x86_64, arm64 | yes | yes | yes | yes | OpenCPN 5.14.2, Ubuntu 26.04 container with a relaxed sandbox |
| Flatpak 25.08 x86_64, aarch64 | yes | yes | yes | yes | OpenCPN 5.14.2 from Flathub |
| Debian 13 x86_64, arm64 | yes | yes | yes | yes | OpenCPN 5.14.1, Debian 13 container |
| Debian 13 armhf | yes | yes | yes | yes | OpenCPN 5.14.1, Debian 13 container, emulated |
| Debian 12 x86_64, arm64 | yes | yes | yes | yes | OpenCPN 5.14.2, Ubuntu 24.04 container |
| Debian 12 armhf | yes | not tested | not tested | not tested | package content only |
| Windows (32-bit OpenCPN) | yes | yes | yes | yes | OpenCPN 5.14.2, Windows 10 virtual machine |
| macOS universal | yes, test build | yes | yes | yes | OpenCPN 5.14.2, macOS 15 virtual machine; x86_64 through Rosetta |

"Installs" means the import with `opencpn-cmd`. Section 2 has the details per package. Section 7 says how it was tested and what was not tested.

## 2. All platforms

Meaning of "Change" (compared with `688459d8`):

- **unchanged**: the row or job is the same as before.
- **changed**: the row or job existed and has a change.
- **new**: added by that pull request.

Package files are named `PersonalDepth-<version>_<suffix>.tar.gz`. The version in these runs is `0.1.0-dev.1`. The tuple is target / target version / target arch, as written in `metadata.xml`.

"Works" means: the package was imported with `opencpn-cmd`, the plugin loaded in OpenCPN, and it drew synthetic test soundings.

| # | Platform | Runner / container | Change | Package suffix | Tuple | Builds | Works in OpenCPN (version, source) |
|---|---|---|---|---|---|---|---|
| 1 | Debian 12 x86_64 | ubuntu-24.04 / debian:bookworm | unchanged | `debian-x86_64-12-x86_64` | debian-x86_64 / 12 / x86_64 | yes | Yes on **Ubuntu 24.04** with 5.14.2 (OpenCPN PPA). No with Debian 12's own 5.10.2 (bookworm-backports). |
| 2 | Debian 13 x86_64 | ubuntu-24.04 / debian:trixie | changed (`n/a` to `13`) | `debian-x86_64-13-x86_64` | debian-x86_64 / 13 / x86_64 | yes | Yes, 5.14.1 (trixie-backports; it reports 5.14.0). |
| 3 | Debian 12 arm64 | ubuntu-24.04-arm / debian:bookworm | unchanged | `debian-arm64-12-arm64` | debian-arm64 / 12 / arm64 | yes | Yes on **Ubuntu 24.04** arm64 with 5.14.2 (PPA). Not tested on Debian 12 or Raspberry Pi OS. |
| 4 | Debian 13 arm64 | ubuntu-24.04-arm / debian:trixie | changed (`n/a` to `13`) | `debian-arm64-13-arm64` | debian-arm64 / 13 / arm64 | yes | Yes, 5.14.1 (trixie-backports; reports 5.14.0). |
| 5 | Debian 12 armhf | ubuntu-24.04 / debian:bookworm, QEMU | unchanged | `debian-armhf-12-armhf` | debian-armhf / 12 / armhf | yes | **Not tested.** Only the package content was checked. |
| 6 | Debian 13 armhf | ubuntu-24.04 / debian:trixie, QEMU | new | `debian-armhf-13-armhf` | debian-armhf / 13 / armhf | yes | Yes, 5.14.1 (trixie-backports; reports 5.14.0). Under emulation only. |
| 7 | Ubuntu 24.04 x86_64 | ubuntu-24.04 / ubuntu:24.04 | new | `ubuntu-x86_64-24.04-x86_64` | ubuntu-x86_64 / 24.04 / x86_64 | yes | Yes, 5.14.2 (PPA). |
| 8 | Ubuntu 24.04 arm64 | ubuntu-24.04-arm / ubuntu:24.04 | new | `ubuntu-arm64-24.04-arm64` | ubuntu-arm64 / 24.04 / arm64 | yes | Yes, 5.14.2 (PPA). |
| 9 | Ubuntu 26.04 x86_64 | ubuntu-24.04 / ubuntu:26.04 | new | `ubuntu-x86_64-26.04-x86_64` | ubuntu-x86_64 / 26.04 / x86_64 | yes | Yes, 5.14.2 (PPA). Container with a relaxed sandbox, see section 7. |
| 10 | Ubuntu 26.04 arm64 | ubuntu-24.04-arm / ubuntu:26.04 | new | `ubuntu-arm64-26.04-arm64` | ubuntu-arm64 / 26.04 / arm64 | yes | Yes, 5.14.2 (PPA). Container with a relaxed sandbox, see section 7. |
| 11 | Flatpak x86_64 | ubuntu-24.04 / sandbox of the OpenCPN app, runtime 25.08 | new | `flatpak-x86_64-25.08-x86_64` | flatpak-x86_64 / 25.08 / x86_64 | yes | Yes, 5.14.2-1+bd6986a (Flathub). |
| 12 | Flatpak aarch64 | ubuntu-24.04-arm / sandbox of the OpenCPN app, runtime 25.08 | new | `flatpak-aarch64-25.08-aarch64` | flatpak-aarch64 / 25.08 / aarch64 | yes | Yes, 5.14.2-1+bd6986a (Flathub). |
| 13 | Windows (32-bit OpenCPN) | windows-2022 | unchanged | `msvc-wx32-10` | msvc-wx32 / 10 / x86_64 | yes | Yes, 5.14.2-0+37fcbab on a Windows 10 virtual machine. |
| 14 | macOS universal | macos-15 | changed (wxWidgets 3.2.9, one cmake argument) | `darwin-wx32-10-universal` | darwin-wx32 / 10 / arm64;x86_64 | yes, in a test build (run 52194452511) | Yes, 5.14.2 official package, macOS 15, arm64 and x86_64 (Rosetta). |

The "No with Debian 12's own 5.10.2" in row 1 comes from an earlier test with a package built from `688459d8` (section 5).

The Windows package has `target-arch` `x86_64`, although the library is 32-bit. This is the setting in `CMakeLists.txt`. The 32-bit OpenCPN accepts it: for `msvc-wx32` it compares only the target name.

SHA-256 of the 13 tested Linux, Flatpak and Windows package files (the macOS one is in section 6):

| Package suffix | SHA-256 |
|---|---|
| `debian-x86_64-12-x86_64` | `aa5dbfe02c510db617e4124374c8cf1793dde58e95ab1997e285fdea23844723` |
| `debian-x86_64-13-x86_64` | `134c01a35cde06b60cc8b2e26095197438f69accc94c65d636c43b07bf446b52` |
| `debian-arm64-12-arm64` | `8b951ac4993612907782f933ab8f348cc8ee7623e26facf99f8d9601615fa69f` |
| `debian-arm64-13-arm64` | `2e9e58311ca39ad3bfa56c5d1a4101e45da5a75180607e04175d98acb88d37f9` |
| `debian-armhf-12-armhf` | `c9cefadf9559accaf3e83889d394c1a645a1204e04b798583b979be28be0cdd7` |
| `debian-armhf-13-armhf` | `06f34d61f5289f51e67a8c7512a672b25fb71cd3ef358aea85f50f54aa3a93fa` |
| `ubuntu-x86_64-24.04-x86_64` | `c34869e05aaefd98a5fdd203fdcaaa89b01f8e6adef058a0ed384b2159d23e3d` |
| `ubuntu-arm64-24.04-arm64` | `80121c77799186c321c8e5a06d4af4b67bd23eb1a005c6eaaf858fb49458dd00` |
| `ubuntu-x86_64-26.04-x86_64` | `93deb8fc82a3f56a2502bde09281362120f9700c65cd095d10cd49d9d7d01ae9` |
| `ubuntu-arm64-26.04-arm64` | `2bb852b7d3a2c57550be3919a92228a30839d84cabbf3a153d800377b07f773b` |
| `flatpak-x86_64-25.08-x86_64` | `5896dae36ffc7e211a8452c6e24349e0d71542a6df05c4b03971efe53ce71378` |
| `flatpak-aarch64-25.08-aarch64` | `d9399f6dc2e5f1d0bda9fa5f5e9bef00cba0b20492595a222442f033e9c1ad26` |
| `msvc-wx32-10` | `25cea49524cfe03760f2e6d7fa07ac75afb7090e1734918cbb3c43b09d07072c` |

These are `0.1.0-dev.1` builds. A new build gives other hashes. The tested files are the artifacts of [run 52179468835](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52179468835). A GitHub login is needed to download them. The artifacts expire on 2027-03-27. The logs of the linked runs are also kept for a limited time only.

## 3. How to run each build by hand

The commands are those of the workflow. The workflow variables are replaced with real values. `dev.1` is the pre-release string. The workflow uses `dev.<run number>`, or for a tag such as `v0.1.0-beta.4` the part `beta.4`. A tag without a hyphen, such as `v0.1.0`, gives an empty string.

These commands were not run by hand exactly as printed here. The Linux, Flatpak and Windows build commands ran as workflow steps in run 52179468835. The macOS build ran as a separate test build in run 52194452511, with the same wxWidgets version and cmake argument.

Start from a clean checkout:

```sh
git clone https://github.com/margouilla/PersonalDepth_pi.git
cd PersonalDepth_pi
```

All builds need network access. CMake downloads `opencpn-libs`.

### Linux packages (rows 1 to 10)

Needed: Docker, and a bash shell on Linux, macOS or WSL. The commands do not work in PowerShell as printed. Run the command in the root of the repository. The package appears in `dist/`.

The container runs as root, so `build-ci/` and `dist/` belong to root. All rows use the same `build-ci/` folder. Use a new checkout for each platform, or run `sudo rm -rf build-ci` between two platforms. In the workflow each job has its own checkout.

The arguments of the script are: target, target version, arch, pre-release, tests (`1` full, `light`, `0` none).

The arm64 rows ran natively on arm64 runners. Run them on an arm64 computer. They were not built under emulation.

The armhf rows ran on an x86_64 runner with QEMU (`docker/setup-qemu-action@v4`). The armhf builds are slow: the two jobs took 17 and 27 minutes. To register QEMU on an x86_64 computer (again after each restart), the action runs this:

```sh
docker run --privileged --rm tonistiigi/binfmt --install all
```

It changes the binary format settings of the host kernel.

```sh
# 1. Debian 12 x86_64
docker run --rm --platform linux/amd64 -v "$PWD:/src" -w /src debian:bookworm \
  bash tools/ci/build-linux.sh debian-x86_64 12 x86_64 dev.1 1

# 2. Debian 13 x86_64
docker run --rm --platform linux/amd64 -v "$PWD:/src" -w /src debian:trixie \
  bash tools/ci/build-linux.sh debian-x86_64 13 x86_64 dev.1 1

# 3. Debian 12 arm64
docker run --rm --platform linux/arm64 -v "$PWD:/src" -w /src debian:bookworm \
  bash tools/ci/build-linux.sh debian-arm64 12 arm64 dev.1 1

# 4. Debian 13 arm64
docker run --rm --platform linux/arm64 -v "$PWD:/src" -w /src debian:trixie \
  bash tools/ci/build-linux.sh debian-arm64 13 arm64 dev.1 1

# 5. Debian 12 armhf (QEMU)
docker run --rm --platform linux/arm/v7 -v "$PWD:/src" -w /src debian:bookworm \
  bash tools/ci/build-linux.sh debian-armhf 12 armhf dev.1 light

# 6. Debian 13 armhf (QEMU)
docker run --rm --platform linux/arm/v7 -v "$PWD:/src" -w /src debian:trixie \
  bash tools/ci/build-linux.sh debian-armhf 13 armhf dev.1 light

# 7. Ubuntu 24.04 x86_64
docker run --rm --platform linux/amd64 -v "$PWD:/src" -w /src ubuntu:24.04 \
  bash tools/ci/build-linux.sh ubuntu-x86_64 24.04 x86_64 dev.1 1

# 8. Ubuntu 24.04 arm64
docker run --rm --platform linux/arm64 -v "$PWD:/src" -w /src ubuntu:24.04 \
  bash tools/ci/build-linux.sh ubuntu-arm64 24.04 arm64 dev.1 1

# 9. Ubuntu 26.04 x86_64
docker run --rm --platform linux/amd64 -v "$PWD:/src" -w /src ubuntu:26.04 \
  bash tools/ci/build-linux.sh ubuntu-x86_64 26.04 x86_64 dev.1 1

# 10. Ubuntu 26.04 arm64
docker run --rm --platform linux/arm64 -v "$PWD:/src" -w /src ubuntu:26.04 \
  bash tools/ci/build-linux.sh ubuntu-arm64 26.04 arm64 dev.1 1
```

### Flatpak (rows 11 and 12)

Needed:

- `flatpak`. If it is missing, the script installs it with `sudo apt-get`. On a system without apt, install it first.
- A computer of the target architecture. The script takes the architecture of the machine.
- Network access to Flathub.

The script installs the OpenCPN app and its SDK in the Flatpak installation of the current user. It builds inside the sandbox of the app.

The command is the same for x86_64 and aarch64:

```sh
bash tools/ci/build-flatpak.sh 25.08 dev.1
```

Before a second run with another pre-release string, remove `dist/` and `build-flatpak/`. The check at the end of the script expects one Flatpak package in `dist/`.

### Windows (row 13)

Needed: Visual Studio 2022 with the C++ tools for x86 (Visual Studio or Build Tools), CMake, Git, and 7-Zip with `7z` in `PATH`. PowerShell.

The commands below stop the shell with `exit 1` on an error. Save them as a script file outside the repository, and run it in the root of the repository. Start it with `pwsh -ExecutionPolicy Bypass -File C:\path\build-windows.ps1`. The workflow used PowerShell 7. The download commands were not run in Windows PowerShell 5.1.

The commands need Visual Studio 2022. The script `build.ps1` in this repository uses Visual Studio 2026 (`Visual Studio 18 2026`). `build.ps1` was not run in these tests.

```powershell
$ErrorActionPreference = 'Stop'   # by hand only; GitHub sets this itself
$env:WX_VERSION = '3.2.6'

# wxWidgets, official 32-bit MSVC binaries, unpacked to C:\wx (only once)
$base = "https://github.com/wxWidgets/wxWidgets/releases/download/v$env:WX_VERSION"
Invoke-WebRequest "$base/wxWidgets-$env:WX_VERSION-headers.7z" -OutFile headers.7z
Invoke-WebRequest "$base/wxMSW-$($env:WX_VERSION)_vc14x_Dev.7z" -OutFile dev.7z
7z x headers.7z -oC:\wx -y | Out-Null
7z x dev.7z -oC:\wx -y | Out-Null
Get-ChildItem C:\wx\lib

# build, tests, package
cmake -S . -B build -G "Visual Studio 17 2022" -A Win32 -DPD_WITH_GDAL=OFF -Wno-dev `
  -DwxWidgets_ROOT_DIR=C:\wx -DwxWidgets_LIB_DIR=C:\wx\lib\vc14x_dll `
  "-DPD_PRE=dev.1"
if ($LASTEXITCODE) { exit 1 }
cmake --build build --config Release
if ($LASTEXITCODE) { exit 1 }
ctest --test-dir build -C Release --output-on-failure
if ($LASTEXITCODE) { exit 1 }
cmake --build build --config Release --target pd-package
if ($LASTEXITCODE) { exit 1 }
Get-ChildItem dist
```

An earlier test ran the same build commands at `688459d8` on Windows 10 with PowerShell 5.1, VS Build Tools 17.14 (cl 19.44.35229), CMake 3.31.6 and wxWidgets 3.2.6. In that test wxWidgets was downloaded and unpacked in another way, into another folder.

### macOS (row 14)

Needed: Xcode and CMake. These are the commands of the macOS job in `build.yml`. A build by hand on a Mac needs `-DCMAKE_CXX_FLAGS=-DwxDEBUG_LEVEL=0` too, or OpenCPN cannot load the plugin (section 6). Stop at the first error: GitHub runs these steps with `bash -e`, an interactive shell does not.

```sh
export WX_VERSION=3.2.9
export MACOSX_DEPLOYMENT_TARGET=11.0

# wxWidgets, universal (only once)
curl -sSL -o wx.tar.bz2 \
  https://github.com/wxWidgets/wxWidgets/releases/download/v$WX_VERSION/wxWidgets-$WX_VERSION.tar.bz2
tar xjf wx.tar.bz2
mkdir wxbuild && cd wxbuild
../wxWidgets-$WX_VERSION/configure --prefix="$HOME/wx-universal" \
  --with-osx_cocoa --enable-universal_binary=arm64,x86_64 \
  --with-macosx-version-min=11.0 --with-opengl \
  --with-libpng=builtin --with-libjpeg=builtin --with-libtiff=builtin \
  --with-zlib=builtin --with-expat=builtin --with-regex=builtin \
  --without-liblzma --disable-webview --disable-mediactrl
make -j"$(sysctl -n hw.ncpu)"
make install
cd ..   # by hand only; in the workflow each step starts in the root

# build, tests, package (from the root of the repository)
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DPD_WITH_GDAL=OFF \
  -DwxWidgets_CONFIG_EXECUTABLE="$HOME/wx-universal/bin/wx-config" \
  -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64" -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 \
  -DCMAKE_CXX_FLAGS=-DwxDEBUG_LEVEL=0 -DPD_PRE="dev.1"
cmake --build build -j"$(sysctl -n hw.ncpu)"
(cd build && ctest --output-on-failure)
lipo -info build/libPersonalDepth_pi.dylib
otool -L build/libPersonalDepth_pi.dylib
cmake --build build --target pd-package
```

## 4. Full text of the scripts

These texts are copies, made for that pull request. The files in the repository are the truth: if a copy differs, use the file.

### 4.1 `tools/ci/build-linux.sh` (unchanged; used by rows 1 to 10)

```bash
#!/bin/bash
# PersonalDepth_pi - compilation Linux dans un conteneur Debian (GitHub Actions)
# Usage : tools/ci/build-linux.sh <target> <target-version> <target-arch> [pré-version] [tests 0/1/light]
#   tests light : tests allégés (émulation QEMU, ex. armhf)
# ex.   : tools/ci/build-linux.sh debian-arm64 12 arm64 beta.4 1
set -euo pipefail
target=$1 tversion=$2 tarch=$3 pre=${4:-} tests=${5:-1}
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q --no-install-recommends \
  build-essential cmake git ca-certificates pkg-config libwxgtk3.2-dev libgl-dev
cmake -S . -B build-ci -DCMAKE_BUILD_TYPE=Release -DPD_WITH_GDAL=OFF \
  -DPD_TARGET="$target" -DPD_TARGET_VERSION="$tversion" -DPD_TARGET_ARCH="$tarch" -DPD_PRE="$pre"
cmake --build build-ci -j"$(nproc)"
if [ "$tests" = 1 ]; then
  (cd build-ci && ctest --output-on-failure)
elif [ "$tests" = light ]; then
  (cd build-ci && PD_TEST_LIGHT=1 ctest --output-on-failure)
fi
cmake --build build-ci --target pd-package
ls -l dist
```

### 4.2 `tools/ci/build-flatpak.sh` (new; used by rows 11 and 12)

```bash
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
```

### 4.3 Windows job in `build.yml` (unchanged)

```yaml
  windows:
    name: Windows (OpenCPN 32 bits)
    runs-on: windows-2022
    env:
      WX_VERSION: 3.2.6
    steps:
      - uses: actions/checkout@v5
      - name: Pré-version
        id: ver
        shell: bash
        run: |
          pre="dev.${GITHUB_RUN_NUMBER}"
          if [[ "$GITHUB_REF" == refs/tags/v* ]]; then
            v="${GITHUB_REF_NAME#v}"; pre=""; [[ "$v" == *-* ]] && pre="${v#*-}"
          fi
          echo "pre=$pre" >> "$GITHUB_OUTPUT"
      - name: Cache wxWidgets
        id: wxcache
        uses: actions/cache@v5
        with:
          path: C:\wx
          key: wx-${{ env.WX_VERSION }}-msvc-x86-v1
      - name: wxWidgets (binaires officiels MSVC 32 bits)
        if: steps.wxcache.outputs.cache-hit != 'true'
        shell: pwsh
        run: |
          $base = "https://github.com/wxWidgets/wxWidgets/releases/download/v$env:WX_VERSION"
          Invoke-WebRequest "$base/wxWidgets-$env:WX_VERSION-headers.7z" -OutFile headers.7z
          Invoke-WebRequest "$base/wxMSW-$($env:WX_VERSION)_vc14x_Dev.7z" -OutFile dev.7z
          7z x headers.7z -oC:\wx -y | Out-Null
          7z x dev.7z -oC:\wx -y | Out-Null
          Get-ChildItem C:\wx\lib
      - name: Compilation, tests, paquet
        shell: pwsh
        run: |
          cmake -S . -B build -G "Visual Studio 17 2022" -A Win32 -DPD_WITH_GDAL=OFF -Wno-dev `
            -DwxWidgets_ROOT_DIR=C:\wx -DwxWidgets_LIB_DIR=C:\wx\lib\vc14x_dll `
            "-DPD_PRE=${{ steps.ver.outputs.pre }}"
          if ($LASTEXITCODE) { exit 1 }
          cmake --build build --config Release
          if ($LASTEXITCODE) { exit 1 }
          ctest --test-dir build -C Release --output-on-failure
          if ($LASTEXITCODE) { exit 1 }
          cmake --build build --config Release --target pd-package
          if ($LASTEXITCODE) { exit 1 }
          Get-ChildItem dist
      - uses: actions/upload-artifact@v6
        with:
          name: msvc-wx32
          path: dist/*.tar.gz
          if-no-files-found: error
```

### 4.4 macOS job in `build.yml` (changed: wxWidgets 3.2.9 and `wxDEBUG_LEVEL=0`)

```yaml
  macos:
    name: macOS 11+ (Intel et Apple Silicon)
    runs-on: macos-15
    env:
      WX_VERSION: 3.2.9
      MACOSX_DEPLOYMENT_TARGET: '11.0'
    steps:
      - uses: actions/checkout@v5
      - name: Pré-version
        id: ver
        shell: bash
        run: |
          pre="dev.${GITHUB_RUN_NUMBER}"
          if [[ "$GITHUB_REF" == refs/tags/v* ]]; then
            v="${GITHUB_REF_NAME#v}"; pre=""; [[ "$v" == *-* ]] && pre="${v#*-}"
          fi
          echo "pre=$pre" >> "$GITHUB_OUTPUT"
      - name: Cache wxWidgets
        id: wxcache
        uses: actions/cache@v5
        with:
          path: ~/wx-universal
          key: wx-${{ env.WX_VERSION }}-universal-macos11-v1
      - name: wxWidgets universel (arm64 + x86_64, macOS 11)
        if: steps.wxcache.outputs.cache-hit != 'true'
        run: |
          curl -sSL -o wx.tar.bz2 \
            https://github.com/wxWidgets/wxWidgets/releases/download/v$WX_VERSION/wxWidgets-$WX_VERSION.tar.bz2
          tar xjf wx.tar.bz2
          mkdir wxbuild && cd wxbuild
          ../wxWidgets-$WX_VERSION/configure --prefix="$HOME/wx-universal" \
            --with-osx_cocoa --enable-universal_binary=arm64,x86_64 \
            --with-macosx-version-min=11.0 --with-opengl \
            --with-libpng=builtin --with-libjpeg=builtin --with-libtiff=builtin \
            --with-zlib=builtin --with-expat=builtin --with-regex=builtin \
            --without-liblzma --disable-webview --disable-mediactrl
          make -j"$(sysctl -n hw.ncpu)"
          make install
      - name: Compilation
        # wxDEBUG_LEVEL=0 : le wxWidgets d'OpenCPN.app est compilé sans les assertions
        # (wxTheAssertHandler…) ; sans cette option, OpenCPN ne peut pas charger le plugin
        run: |
          cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DPD_WITH_GDAL=OFF \
            -DwxWidgets_CONFIG_EXECUTABLE="$HOME/wx-universal/bin/wx-config" \
            -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64" -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 \
            -DCMAKE_CXX_FLAGS=-DwxDEBUG_LEVEL=0 -DPD_PRE="${{ steps.ver.outputs.pre }}"
          cmake --build build -j"$(sysctl -n hw.ncpu)"
          (cd build && ctest --output-on-failure)
          lipo -info build/libPersonalDepth_pi.dylib
          otool -L build/libPersonalDepth_pi.dylib
          cmake --build build --target pd-package
      - uses: actions/upload-artifact@v6
        with:
          name: darwin-wx32
          path: dist/*.tar.gz
          if-no-files-found: error
```

### 4.5 Changes of `build.yml` against `688459d8` (new rows, the two changed rows, the Flatpak job, the macOS job)

```diff
diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index c3d9328..6d2381c 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -1,4 +1,4 @@
-# PersonalDepth_pi - compilation Windows / Linux / Raspberry Pi / macOS
+# PersonalDepth_pi - compilation Windows / Linux / Raspberry Pi / macOS / Flatpak
 #
 # - à chaque push sur main, pull request (ou à la main, onglet Actions › Run
 #   workflow) : compilation + tests sur chaque plateforme ; les paquets sont
@@ -40,7 +40,7 @@ jobs:
             image: debian:trixie
             platform: linux/amd64
             target: debian-x86_64
-            tversion: 'n/a'
+            tversion: '13'
             arch: x86_64
             tests: 1
           - name: Debian 12 / Raspberry Pi OS bookworm arm64
@@ -56,7 +56,7 @@ jobs:
             image: debian:trixie
             platform: linux/arm64
             target: debian-arm64
-            tversion: 'n/a'
+            tversion: '13'
             arch: arm64
             tests: 1
           - name: Debian 12 / Raspberry Pi OS bookworm armhf (32 bits)
@@ -67,6 +67,46 @@ jobs:
             tversion: '12'
             arch: armhf
             tests: light   # émulation qemu : lente, tests allégés
+          - name: Debian 13 armhf (32 bits)
+            runner: ubuntu-24.04
+            image: debian:trixie
+            platform: linux/arm/v7
+            target: debian-armhf
+            tversion: '13'
+            arch: armhf
+            tests: light
+          - name: Ubuntu 24.04 x86_64
+            runner: ubuntu-24.04
+            image: ubuntu:24.04
+            platform: linux/amd64
+            target: ubuntu-x86_64
+            tversion: '24.04'
+            arch: x86_64
+            tests: 1
+          - name: Ubuntu 24.04 arm64
+            runner: ubuntu-24.04-arm
+            image: ubuntu:24.04
+            platform: linux/arm64
+            target: ubuntu-arm64
+            tversion: '24.04'
+            arch: arm64
+            tests: 1
+          - name: Ubuntu 26.04 x86_64
+            runner: ubuntu-24.04
+            image: ubuntu:26.04
+            platform: linux/amd64
+            target: ubuntu-x86_64
+            tversion: '26.04'
+            arch: x86_64
+            tests: 1
+          - name: Ubuntu 26.04 arm64
+            runner: ubuntu-24.04-arm
+            image: ubuntu:26.04
+            platform: linux/arm64
+            target: ubuntu-arm64
+            tversion: '26.04'
+            arch: arm64
+            tests: 1
     steps:
       - uses: actions/checkout@v5
       - name: Pré-version (tag v0.1.0-beta.4 -> beta.4)
@@ -96,7 +136,7 @@ jobs:
     name: macOS 11+ (Intel et Apple Silicon)
     runs-on: macos-15
     env:
-      WX_VERSION: 3.2.6
+      WX_VERSION: 3.2.9
       MACOSX_DEPLOYMENT_TARGET: '11.0'
     steps:
       - uses: actions/checkout@v5
@@ -131,11 +171,13 @@ jobs:
           make -j"$(sysctl -n hw.ncpu)"
           make install
       - name: Compilation
+        # wxDEBUG_LEVEL=0 : le wxWidgets d'OpenCPN.app est compilé sans les assertions
+        # (wxTheAssertHandler…) ; sans cette option, OpenCPN ne peut pas charger le plugin
         run: |
           cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DPD_WITH_GDAL=OFF \
             -DwxWidgets_CONFIG_EXECUTABLE="$HOME/wx-universal/bin/wx-config" \
             -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64" -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0 \
-            -DPD_PRE="${{ steps.ver.outputs.pre }}"
+            -DCMAKE_CXX_FLAGS=-DwxDEBUG_LEVEL=0 -DPD_PRE="${{ steps.ver.outputs.pre }}"
           cmake --build build -j"$(sysctl -n hw.ncpu)"
           (cd build && ctest --output-on-failure)
           lipo -info build/libPersonalDepth_pi.dylib
@@ -199,10 +241,44 @@ jobs:
           path: dist/*.tar.gz
           if-no-files-found: error
 
+  flatpak:
+    name: Flatpak ${{ matrix.arch }} (OpenCPN de Flathub)
+    runs-on: ${{ matrix.runner }}
+    permissions:
+      contents: read
+    strategy:
+      fail-fast: false
+      matrix:
+        include:
+          - arch: x86_64
+            runner: ubuntu-24.04
+            runtime: '25.08'
+          - arch: aarch64
+            runner: ubuntu-24.04-arm
+            runtime: '25.08'
+    steps:
+      - uses: actions/checkout@v5
+      - name: Pré-version
+        id: ver
+        shell: bash
+        run: |
+          pre="dev.${GITHUB_RUN_NUMBER}"
+          if [[ "$GITHUB_REF" == refs/tags/v* ]]; then
+            v="${GITHUB_REF_NAME#v}"; pre=""; [[ "$v" == *-* ]] && pre="${v#*-}"
+          fi
+          echo "pre=$pre" >> "$GITHUB_OUTPUT"
+      - name: Compilation, tests, paquet
+        run: bash tools/ci/build-flatpak.sh "${{ matrix.runtime }}" "${{ steps.ver.outputs.pre }}"
+      - uses: actions/upload-artifact@v6
+        with:
+          name: flatpak-${{ matrix.arch }}
+          path: dist/*.tar.gz
+          if-no-files-found: error
+
   release:
     name: Brouillon de release
     if: startsWith(github.ref, 'refs/tags/v')
-    needs: [linux, macos, windows]
+    needs: [linux, macos, windows, flatpak]
     runs-on: ubuntu-24.04
     steps:
       - uses: actions/download-artifact@v7
```

## 5. Findings

### The beta.15 macOS package does not load

The official OpenCPN 5.14.2 for macOS refuses to load it. Section 6 has the cause and the repair.

### OpenCPN 5.14 is the real minimum

The README says "OpenCPN 5.14 or newer". With OpenCPN 5.10.2 the import is accepted, but the plugin does not load: `undefined symbol: _ZTI10HostApi121`. OpenCPN also lacks `GetHostApi`, `toUsrDepth_Plugin` and `toUsrHeight_Plugin` there. The message for an old OpenCPN in the plugin code cannot appear, because the load itself fails. This was measured on x86_64, with packages built from `688459d8` and with the beta.15 packages.

- **Debian 12** offers only OpenCPN 5.10.2 (bookworm-backports). A Debian 12 user cannot run the plugin with a Debian OpenCPN.
- **Debian 13** has 5.10.2 in `trixie` and 5.14.1 in `trixie-backports`. Only the second one can load the plugin.

The Debian 12 x86_64 beta.15 package works on Ubuntu 24.04 with OpenCPN 5.14.2.

### Debian 13: target version `13` instead of `n/a`

| OpenCPN | reports | package with `n/a` | package with `13` |
|---|---|---|---|
| 5.10.2 (trixie) | `n/a` | accepted, does not load | refused |
| 5.14.1 (trixie-backports) | `13` | refused | accepted, loads, draws |

So the beta.15 Debian 13 x86_64 package did not work with either of the two: 5.14.1 refuses it, 5.10.2 does not load it. Both Debian 13 rows (x86_64, arm64) now use `13`. The file names do not change.

**One group loses.** Debian testing (forky) and sid have OpenCPN 5.14.2 (`1:5.14.2+dfsg-3`). Its binary contains the version `n/a` (read from the file, not run). By OpenCPN's import code (read, not run), it accepts an `n/a` package and refuses a `13` package. The plugin was not run on forky or sid. Separate rows with `n/a` could serve these users. That pull request does not have them.

The comment in `CMakeLists.txt` lines 215-216 says that Debian 13 reports `n/a`. This is true only for 5.10.2.

### Ubuntu 26.04

The Debian 12 x86_64 beta.15 package is accepted on Ubuntu 24.04, but **refused** on Ubuntu 26.04 (`Incompatible plugin detected`). The Debian 13 package of beta.15 is refused on both. So Ubuntu needs its own rows. On Ubuntu 24.04 both the Debian 12 and the Ubuntu 24.04 package are accepted; a download table should name one of them.

### Flatpak follows the app on Flathub, and the release depends on it

The script takes wxWidgets from the installed OpenCPN app, and the SDK from the runtime of that app. Each matrix row names the runtime (`25.08`). If Flathub moves the app to another runtime, the script stops with a message. It does not silently make a package for another target. The `opencpn-libs` and the app version are not fixed.

The release job now has `needs: [linux, macos, windows, flatpak]`. So a Flathub outage or a change of the app stops the draft release. To make the release without the Flatpak packages in that case, keep `needs` and set this `if:` on the release job (not run):

```yaml
if: ${{ !cancelled() && startsWith(github.ref, 'refs/tags/v') && needs.linux.result == 'success' && needs.macos.result == 'success' && needs.windows.result == 'success' }}
```

The release job also needs the macOS job. At `688459d8` that job fails without a wxWidgets cache (section 6).

The release job itself was never run: it runs only for a `v*` tag, and no tag was pushed in the tests.

When this guide was written, the README and the two user guides still said that Flatpak OpenCPN is not supported.

### Left out: Raspberry Pi OS 32-bit

The OpenCPN binaries of Raspbian trixie and forky contain the target `raspbian-armhf` with version `n/a`, not `debian-armhf` (read from the files, not run). Raspbian trixie has 5.10.2, which is too old for the plugin. The only Raspbian found with 5.14.2 is testing (forky). So there is no row for it. No package was tested on Raspberry Pi OS. This also concerns the line "Raspberry Pi OS 32-bit bookworm" in the README.

### Left out: Flatpak 24.08

The stable Flathub builds of OpenCPN on runtime 24.08 stop at 5.12.4, below the minimum of the plugin. A 24.08 x86_64 package was built once, from `688459d8`, but not loaded.

### `opencpn-libs` is not pinned

`CMakeLists.txt` takes the `main` branch of `opencpn-libs` at configure time. Two builds of one tag can differ. The earlier builds in virtual machines used commit `2432bd722b1a1fc5d3854ea63282f64503fe21b6`. The commit used in run 52179468835 was not recorded.

### `tools/probe/build.sh` fails

It stops with `src/core/Archive.cpp:15:10: fatal error: 7z.h: No such file or directory`, then `CatalogBuiltin.inc` is also missing. The script has no LZMA sources or include path, and CMake generates `CatalogBuiltin.inc`. This was seen on Ubuntu and Debian at `688459d8`. It does not affect the plugin build.

### A fault of OpenCPN 5.14.2 in containers without a terminal

This matters only for automated tests. OpenCPN 5.14.2 redirects `stderr` while it starts PortAudio, and then opens `/dev/tty`. Without a terminal this fails and file descriptor 2 stays closed. The X display connection then gets descriptor 2. On Ubuntu 26.04 in Docker, the image loader (glycin) cannot make its sandbox and writes a warning to descriptor 2. The X server closes the connection, and OpenCPN exits with code 1, also without the plugin. This made the Ubuntu 26.04 jobs of the [first load test run](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52181784999) fail. Two other jobs of that first run were red for another reason: the package of Debian 13 armhf was not there yet (Debian 13 armhf, and the package content check). The later run gives the container a working sandbox (unprivileged user namespaces, seccomp and AppArmor unconfined). Whether this happens on a real desktop was not checked.

## 6. macOS

Two things were wrong with macOS. That pull request repairs both, in the macOS job only. Nothing in `src/` or `CMakeLists.txt` changed.

**The published beta.15 does not load in the official OpenCPN 5.14.2.** The import is accepted. Then the log has `Symbol not found: _wxTheAssertHandler`, and OpenCPN tells the user that the plugin will be uninstalled. This was seen on arm64 and on x86_64. The plugin asks for wxWidgets assertion symbols, and the wxWidgets inside OpenCPN does not have them. One cmake argument repairs it: `-DCMAKE_CXX_FLAGS=-DwxDEBUG_LEVEL=0`. It turns off wxWidgets assertions in the plugin's own code.

**wxWidgets 3.2.6 does not build with Xcode 16.4.** The bundled zlib stops at `fdopen` ([job](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52179468835/job/161353200663)). With the system zlib, the bundled libpng does not find `fp.h` ([run 52183811483](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52183811483)). The job now uses wxWidgets 3.2.9, the version inside the official OpenCPN 5.14.2 for macOS. [The last run on `main` before that pull request](https://github.com/margouilla/PersonalDepth_pi/actions/runs/46044002572) passed because the cache was found and the wxWidgets step was skipped. On 28 December 2026 the cache list of this repository was empty.

**Test.** [Run 52194452511](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52194452511): a `macos-15` runner (macOS 15.8.3, arm64) with the official OpenCPN 5.14.2 package. The repaired plugin was imported, loaded and drew the test soundings, on arm64 and on x86_64 through Rosetta. A 3.2.9 package without the argument did not load. The tested package is `0.1.0-dev.502`, SHA-256 `d33b4aa150843be57d45ae59c66019b9d480152a1a05c0c67f0175f7bedaa72f`. It was built separately, with the same wxWidgets version and argument, not by the final workflow file. `opencpn-cmd load-plugin` prints `Load error` also for this working package.

**Limits.** A virtual machine with a software renderer. No real Mac, no Intel Mac, no other macOS version. No plugin dialogs. No downloaded file with the quarantine mark.

## 7. How it was tested

**Build.** Run 52179468835 built all Linux, Flatpak and Windows packages (13 packages), before the change of the macOS job. Its macOS job failed (section 6). `test_core` is part of each successful job; the armhf rows run the light version. The macOS build and load test are in section 6.

**Run of the final workflow.** [Run 52209300910](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52209300910): all 13 Linux, Flatpak and Windows jobs passed. The macOS job did not start in ten attempts on 28 December 2026, because GitHub gave the fork no macOS runner. So on 28 December 2026 the final macOS job as a whole had not run yet. The checks of that pull request show its result. The two changes of the job were tested in a separate build (section 6). [Run 52275408467](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52275408467) repeated the load test with the packages of run 52209300910: the 11 Linux and Flatpak packages loaded and drew. The Debian 12 armhf and Windows packages of that run were checked for content only.

**Package content.** All 13 packages have the expected tuple and one library of the right machine type. The Linux and Flatpak libraries have no RPATH or RUNPATH. The Windows DLL is 32-bit (PE32).

**Load test on Linux and Flatpak.** [Run 52184951668](https://github.com/sea4friends/PersonalDepth_pi/actions/runs/52184951668). OpenCPN ran on a virtual X display (Xvfb, openbox, Mesa llvmpipe). The Ubuntu and Debian 13 packages ran in containers of their own distribution, with OpenCPN from the PPA or from trixie-backports. The Debian 12 packages ran on Ubuntu 24.04. The Flatpak packages ran on the runner. The Debian 13 armhf package ran under QEMU on an arm64 runner. The two Ubuntu 26.04 containers ran with seccomp and AppArmor unconfined, and the runner allowed unprivileged user namespaces. With Docker's default settings OpenCPN stops at start there, also without the plugin (section 5). Each package had four runs: without the plugin, with the plugin and no data, and with synthetic test soundings with `Smooth=1` and `Smooth=0`. The plugin counts as loaded if the log has the line that only its `Init` produces. It counts as drawing if at least 20 % of the chart area differs from both control pictures. The import was done with `opencpn-cmd import-plugin`. The plugin was enabled by a preset configuration line. `opencpn-cmd load-plugin` is not a load test for this plugin: it prints `Load error`, because some symbols exist only in the graphical program.

**Windows.** The same package file as in the run was tested on a Windows 10 virtual machine with OpenCPN 5.14.2 and Mesa llvmpipe: import, load and drawing passed. The beta.15 Windows package passed the same runs.

**Not tested:**

- A real GPU or a non-Mesa driver. A Wayland session.
- Import and enable through the OpenCPN window. The plugin panel and its dialogs. Data import inside the plugin. Tide and vertical datum.
- Raspberry Pi hardware and Raspberry Pi OS.
- Debian 12 armhf: the package content only.
- Debian 13 armhf: under QEMU emulation only, not on real 32-bit hardware.
- The Debian 12 packages on Debian 12 itself (they were loaded on Ubuntu 24.04).
- Debian forky and sid.
- A real Mac, an Intel Mac, macOS versions other than 15, a download with the quarantine mark.
- Long runs. The release job.
