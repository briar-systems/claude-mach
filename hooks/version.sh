#!/bin/sh
# in a mach project, note when the compiler is missing or predates `mach skill`
[ -f mach.toml ] || exit 0
if ! command -v mach >/dev/null 2>&1; then
  echo "mach plugin: no mach compiler on PATH, so the mach language server and the mach skill are off"
elif ! mach skill --help >/dev/null 2>&1; then
  echo "mach plugin: mach $(mach --version 2>/dev/null | head -1) has no \`mach skill\` command, so the mach skill is empty. mach 7.15.0 or later turns it on."
fi
exit 0
