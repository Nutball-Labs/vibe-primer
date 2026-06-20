# scripts/

Build, package, and release scripts generated through AI-assisted development. These
were created iteratively with Claude Code over several months of real project work —
each one solves a specific pain point that came up during vibe coding sessions.

I noticed early on that I was having Claude Code run compiles and monitoring the output
which most of the time was just typical output for a successful build. That used tokens
with no value added to the workflow. So I told him/her/it (?) to generate build scripts 
for all three OSes so I could run the compiles outside of claude to cut the token usage.
Same set of circumstances for creating the packages to distribute a new release.

They're included in vibe-primer as reference implementations. A new vibe coder can
drop these into a project and have a working build-to-release pipeline without burning
tokens asking Claude to figure out cross-platform builds, packaging, or GitHub releases
from scratch every time.

All scripts use `[PROJECT_NAME]`, `[REPO_NAME]`, and `[appname]` placeholders — replace
them when you adopt a script into your project.

---

## Build scripts

| Script | Platform | What it does |
|---|---|---|
| `build-linux.sh` | Linux (Alma/RHEL/Fedora) | CMake configure + parallel build. Supports `--clean`. |
| `build-macos.sh` | macOS (Homebrew) | CMake configure + build, auto-detects Qt6 via Homebrew, handles NFS AppleDouble cleanup and ad-hoc codesigning. |
| `build-windows.ps1` | Windows (MinGW + Qt6) | CMake + Ninja build, runs `windeployqt` for Qt DLL bundling. Supports `-Clean` and `-NoGui`. |

## Packaging scripts

| Script | Platform | What it does |
|---|---|---|
| `package-linux.sh` | Linux | Produces RPM, DEB, and TGZ via CPack. |
| `package-macos.sh` | macOS | Produces .pkg installer, TGZ, and ZIP via CPack/pkgbuild. |
| `package-windows.ps1` | Windows | Produces ZIP via CPack and MSI via WiX 6. |

## Release

| Script | What it does |
|---|---|
| `release.sh` | Uploads packages to a GitHub release using `gh` CLI. Reads version from `lib/version.hpp`, supports per-platform or all-platform uploads. |

## Utilities

| Script | What it does |
|---|---|
| `gen_line_count.sh` | Daily line-count snapshot — scans source, headers, docs, and CMake files, writes a dated markdown report to `Line_Counts/`. Good for tracking project growth over time. |

---

## Why these exist

When you're vibe coding a project from zero to release, you'll inevitably need to:

1. **Build** on multiple platforms with the right flags and toolchains
2. **Package** into formats users actually install (RPM, DEB, MSI, .pkg)
3. **Release** to GitHub with the right tags and assets
4. **Track** how the codebase is growing

Each of these is a multi-step process with platform-specific gotchas (NFS sidecar files
on macOS, MinGW path wrangling on Windows, Qt deployment quirks everywhere). Having
Claude regenerate these from scratch each session wastes tokens and invites subtle
regressions. Better to start with proven scripts and customize from there.
