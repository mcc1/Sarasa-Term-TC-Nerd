#!/bin/bash
# Runs inside an ubuntu:24.04 container with /work mounted to ~/sarasa-tc-nerd.
set -eux

cd /work

# 1. Deps  (python-is-python3 maps `python` -> python3 for the patcher's shebang)
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y --no-install-recommends \
  fontforge python3-fontforge python3-fonttools python-is-python3 \
  p7zip p7zip-full unzip ca-certificates >/dev/null

# 2. Extract sources (idempotent)
if ! ls sarasa/*.ttf >/dev/null 2>&1; then
  rm -rf sarasa-extract
  mkdir -p sarasa-extract sarasa
  7zr x -y -osarasa-extract downloads/SarasaTermTC-TTF-*.7z >/dev/null
  mv sarasa-extract/*.ttf sarasa/
  rm -rf sarasa-extract
fi
if [ ! -d src ]; then
  rm -rf fp-extract
  mkdir fp-extract
  unzip -q downloads/FontPatcher.zip -d fp-extract
  shopt -s dotglob
  cp -r fp-extract/* ./
  rm -rf fp-extract
fi

# 3. Overwrite font-patcher with our TC version, copy otf2otc.py to /work root
cp scripts/font-patcher font-patcher
cp scripts/otf2otc.py otf2otc.py
chmod +x font-patcher

# 4. Wipe stale outputs from previous failed runs
rm -rf sarasa-nerd

# 5. Run the build
bash scripts/build

# 6. Hand outputs back to host UID
chown -R 1000:1000 /work/sarasa-nerd /work/sarasa /work/font-patcher /work/otf2otc.py /work/bin /work/src /work/glyphnames.json /work/readme.md 2>/dev/null || true
