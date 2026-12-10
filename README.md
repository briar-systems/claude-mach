# claude-mach

Mach for Claude Code: the plugin `mach`.

- **Language server.** `mach lsp` serves `.mach` files, so Claude gets definitions, references, hover, document and workspace symbols, call hierarchy, and the compiler's diagnostics after every edit. It is the compiler on your `PATH`, reading `mach.toml` as `mach build .` does.
- **Skill.** `mach`, the authoring guide, copied from `doc/skills/mach` of a mach release. `skills/mach/MACH_VERSION` names that release.
- **Version check.** In a project with a `mach.toml`, a session starts with a note when the installed compiler is a different major version than the skill's.

## Install

```sh
claude plugin marketplace add briar-systems/claude-mach@main
claude plugin install mach@mach
```

It needs `mach` on `PATH`.

## Updating the skill

The skill lives in the mach repository and changes with the language. Copy it from a release tag:

```sh
scripts/sync-skill v7.14.0
```
