#!/bin/sh
# in a mach project, warn when the installed compiler is another major than the skill was written against
[ -f mach.toml ] || exit 0
skill=$(cat "${CLAUDE_PLUGIN_ROOT}/skills/mach/MACH_VERSION" 2>/dev/null | sed 's/^v//')
command -v mach >/dev/null 2>&1 || { echo "mach plugin: no mach compiler on PATH, so the mach language server is off"; exit 0; }
have=$(mach --version 2>/dev/null | head -1)
[ -n "$skill" ] && [ "${have%%.*}" != "${skill%%.*}" ] && echo "mach plugin: the mach skill describes mach $skill but mach $have is installed. Where they differ, the compiler and doc/language in the mach repository win."
exit 0
