---
name: mach
description: "Using the Mach language: load before writing, reviewing or fixing any .mach source or mach.toml, or running the mach compiler. Leads with the rules where C, Rust, Zig and Go habits produce wrong Mach, then the core reference, and lists the topics to load for deeper work: compiler commands, std, generics and comptime, inline assembly, foreign functions and linking, secrecy and constant-time code, and GPU shaders."
allowed-tools: Bash(mach skill:*)
---

!`mach skill --help >/dev/null 2>&1 && mach skill || echo "The mach on PATH is missing or has no mach skill command, so this skill has nothing to load. Tell the user to upgrade mach to a release that ships mach skill. Until then, the language reference is doc/language in https://github.com/briar-systems/mach, and the compiler's diagnostics are the authority."`

Load a topic with `mach skill <topic>` when the work calls for it.
