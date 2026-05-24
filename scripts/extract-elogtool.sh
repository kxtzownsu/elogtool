#!/bin/bash

set -euo pipefail

COREBOOT_ROOT="${1:-/git/MrChromebox/coreboot}"
DEST="${2:-/git/kxtzownsu/elogtool}"

if [ ! -d "$COREBOOT_ROOT" ]; then
  echo "usage: $0 <coreboot_root> [dest_dir]"
  exit 1
fi

if [ "$DEST" = "/" ]; then
  echo "refusing to use / as dest_dir"
  exit 1
fi

echo "extracting elogtool files from $COREBOOT_ROOT to $DEST"

echo "clearing headers"
rm -rf "$DEST/include"
mkdir -p "$DEST/include" "$DEST/src"

copy_file() {
  local source="$1"
  local destination="$2"

  mkdir -p "$(dirname "$DEST/$destination")"
  cp "$source" "$DEST/$destination"
}

echo "copying source files"
mkdir -p "$DEST/src/flashmap"
cp "$COREBOOT_ROOT/util/cbfstool/elogtool.c" "$DEST/src/"
cp "$COREBOOT_ROOT/util/cbfstool/eventlog.c" "$DEST/src/"
cp "$COREBOOT_ROOT/util/cbfstool/common.c" "$DEST/src/"
cp "$COREBOOT_ROOT/util/cbfstool/flashrom.c" "$DEST/src/"
cp "$COREBOOT_ROOT/util/cbfstool/flashmap/valstr.c" "$DEST/src/flashmap/"

mkdir -p "$DEST/src/commonlib/bsd"
cp "$COREBOOT_ROOT/src/commonlib/bsd/elog.c" "$DEST/src/commonlib/bsd/"

echo "copying headers"
copy_file "$COREBOOT_ROOT/util/cbfstool/cbfs.h" "include/cbfs.h"
copy_file "$COREBOOT_ROOT/util/cbfstool/common.h" "include/common.h"
sed -i '/#include <console\/console.h>/d' "$DEST/include/common.h"
copy_file "$COREBOOT_ROOT/util/cbfstool/eventlog.h" "include/eventlog.h"
copy_file "$COREBOOT_ROOT/util/cbfstool/flashrom.h" "include/flashrom.h"
copy_file "$COREBOOT_ROOT/util/cbfstool/flashmap/valstr.h" "include/valstr.h"

copy_file "$COREBOOT_ROOT/src/commonlib/include/commonlib/console/post_codes.h" \
  "include/commonlib/console/post_codes.h"
copy_file "$COREBOOT_ROOT/src/commonlib/include/commonlib/helpers.h" \
  "include/commonlib/helpers.h"

copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/bcd.h" \
  "include/commonlib/bsd/bcd.h"
copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/cb_err.h" \
  "include/commonlib/bsd/cb_err.h"
copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/cbfs_serialized.h" \
  "include/commonlib/bsd/cbfs_serialized.h"
copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/compiler.h" \
  "include/commonlib/bsd/compiler.h"
copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/elog.h" \
  "include/commonlib/bsd/elog.h"
copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/helpers.h" \
  "include/commonlib/bsd/helpers.h"
copy_file "$COREBOOT_ROOT/src/commonlib/bsd/include/commonlib/bsd/sysincludes.h" \
  "include/commonlib/bsd/sysincludes.h"

echo "done, files extracted to $DEST"
