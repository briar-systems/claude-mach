# claude-mach

Mach for Claude Code: the plugin `mach`.

- **Language server.** `mach lsp` serves `.mach` files, so Claude gets definitions, references, hover, document and workspace symbols, call hierarchy, and the compiler's diagnostics after every edit. It is the compiler on your `PATH`, reading `mach.toml` as `mach build .` does.
- **Skills.** The skill `mach` is whatever `mach skill` prints: the core guide to the language, and the index of its topics (compiler commands, std, generics and comptime, inline assembly, foreign functions and linking, secrecy and constant-time code, GPU shaders). Claude loads a topic with `mach skill <topic>` when its work calls for it. The skills are embedded in the compiler, so they always describe the mach you have installed, and the plugin never needs an update to follow the language.
- **Startup note.** In a project with a `mach.toml`, a session starts with a note when `mach` is missing or predates `mach skill`.

## Install

```sh
claude plugin marketplace add briar-systems/claude-mach@main
claude plugin install mach@mach
```

It needs `mach` on `PATH`, at a release that ships `mach skill`.

## Other agents

An agent that reads skill directories but cannot run this plugin can take the same skills as files:

```sh
mach skill --export <skills dir>
```

This writes `mach` and one `mach-<topic>` directory for each topic, each with its `SKILL.md`. Run it again after upgrading mach.
