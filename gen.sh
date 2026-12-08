#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

CONFIG="${CONFIG:-MinimalConfig}"
JVM_XMX="${JVM_XMX:-6G}"
JVM_XSS="${JVM_XSS:-256m}"
NUM_CORES="${NUM_CORES:-1}"
XS_DIR="$PWD/third_party/xiangshan"
export NOOP_HOME="${NOOP_HOME:-$XS_DIR}"

if ! command -v mill >/dev/null 2>&1; then
  mkdir -p build
  [ -x build/mill ] || curl -fsSL -o build/mill https://repo1.maven.org/maven2/com/lihaoyi/mill-dist/0.12.17/mill-dist-0.12.17.exe
  chmod +x build/mill
  export PATH="$PWD/build:$PATH"
fi

if [ ! -e "$XS_DIR/rocket-chip/cde/src" ] || [ ! -e "$XS_DIR/XSCache/OpenNCB" ]; then
  git -C "$XS_DIR" submodule update --init --depth 1
  git -C "$XS_DIR/rocket-chip" submodule update --init --depth 1 cde hardfloat
  git -C "$XS_DIR/XSCache" submodule update --init --depth 1 OpenNCB ZhuJiang
fi

make -C "$XS_DIR" verilog \
  CONFIG="$CONFIG" \
  JVM_XMX="$JVM_XMX" \
  JVM_XSS="$JVM_XSS" \
  NUM_CORES="$NUM_CORES" \
  RELEASE=1

mkdir -p build/rtl
cp -a "$XS_DIR/build/rtl/." build/rtl/

python3 - "$CONFIG" <<'PY'
import glob, hashlib, json, os, sys

cfg = sys.argv[1]
files = sorted(glob.glob("build/rtl/*.sv") + glob.glob("build/rtl/*.v"))
with open("build/rtl/files.f", "w") as fl:
    fl.write("+incdir+build/rtl\n")
    for f in files:
        fl.write(f + "\n")
total_lines = 0
entries = []
for f in files:
    data = open(f, "rb").read()
    lines = data.count(b"\n")
    total_lines += lines
    entries.append({
        "file": os.path.basename(f),
        "bytes": len(data),
        "lines": lines,
        "sha256": hashlib.sha256(data).hexdigest(),
    })

receipt = {
    "package": "xiangshan",
    "config": cfg,
    "top": "XSTop",
    "rtl_files": len(entries),
    "total_lines": total_lines,
    "files": entries[:20],
}
with open("build/receipt.json", "w") as out:
    json.dump(receipt, out, indent=2)
print(f"RECEIPT: config={cfg} files={len(entries)} lines={total_lines}")
PY
