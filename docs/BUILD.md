# Build and Development Guide

## Supported Platforms

The current build infrastructure targets Windows.
Linux support is planned for future development.

## Requirements

| Tool | Purpose |
| --- | --- |
| Git | Version control and build identification |
| GCC | C17 compilation |
| CMake 3.20+ | Build configuration |
| Ninja | Build execution |
| GDB | Debugging (optional) |
| Visual Studio Code | Development environment (optional) |

The recommended Windows toolchain is MSYS2 UCRT64.

All required command-line tools must be available through PATH.

### Toolchain Verification

```sh
git --version
gcc --version
cmake --version
ninja --version
gdb --version
```

## Build Configurations

The project provides two predefined CMake configurations.

### Debug

Intended for development and debugging.

```sh
cmake --preset debug
cmake --build --preset debug
```

### Release

Intended for optimized builds and performance evaluation.

```sh
cmake --preset release
cmake --build --preset release
```

Configuration is required before the first build.

### Clean Build

```sh
cmake --build --preset debug --clean-first
cmake --build --preset release --clean-first
```

### Available Presets

```sh
cmake --list-presets
```

## Build Artifacts

Build outputs are organized by configuration:

```text
build/
├── debug/
│   ├── cell_engine.exe
│   └── artifacts/
├── release/
│   ├── cell_engine.exe
│   └── artifacts/
└── garbage/
```

The executable with a stable filename is used for
development and debugging.

Version-identified copies are stored in the
corresponding artifacts directory.

## Build Identification

Build identifiers are derived from Git history.

| Repository State | Example |
| --- | --- |
| No version tags | `5849bfb` |
| Exact version tag | `v0.1.0` |
| Commits after a tag | `v0.1.0-3-g5849bfb` |
| Modified working tree | `5849bfb-dirty` |

Executable naming convention:

```text
cell_engine-<build-id>.exe
```

### Artifact Retention

- Clean build artifacts are retained.
- Only the latest dirty artifact is retained
  within each build configuration.
- Debug and Release artifacts are stored separately.
- Build artifacts are excluded from version control.

## Experimental Development

The `garbage/` directory provides a local workspace
for temporary experiments and independent prototypes.

Experimental sources are excluded from version control.

### Building an Experiment

Create a C source file inside `garbage/`, then execute:

```sh
cmake "-DSOURCE_FILE=garbage/example.c" "-DSOURCE_DIR=." "-DOUTPUT_DIR=build/garbage" -P cmake/BuildGarbage.cmake
```

### Experimental Artifacts

Each successful compilation produces two files:

```text
example-<build-id>-garbage.exe
example-<build-id>-garbage.c
```

The executable and source snapshot are stored in
`build/garbage/`.

### Retention Policy

- Only the latest successful build of each
  experimental source is retained.
- Failed compilations preserve previous artifacts.
- Source files outside `garbage/` are rejected.
- Experimental artifacts are excluded from Git.

The build identifier refers to the main repository
state, not to the revision of the experimental source.

Source snapshots are temporary recovery copies,
not a replacement for version control.

Use unique experimental source filenames to avoid
artifact collisions.

### Promoting Experiments

Promising experiments may be developed into project
features through dedicated feature branches.

Research prototypes and reproducible benchmarks may
eventually become tracked components of the repository.

## Visual Studio Code

Recommended extensions:

- C/C++ (Microsoft)
- CMake Tools (Microsoft)

Shared configuration files are provided in `.vscode/`.

### Build Tasks

| Task | Purpose |
| --- | --- |
| Build: Debug | Build the main project in Debug mode |
| Build: Release | Build the main project in Release mode |
| Build: Garbage | Build the active experimental C file |

Tasks are available through the command palette:

`Tasks: Run Task`

### Suggested Keyboard Shortcuts

| Shortcut | Action |
| --- | --- |
| Ctrl+B | Debug build |
| Ctrl+Alt+R | Release build |
| Ctrl+Alt+B | Experimental build |
| F5 | Start debugging |
| Ctrl+F5 | Run without debugging |

Custom keyboard shortcuts are user-specific and are
not stored in the repository.

## Debugging

The project provides a predefined GDB launch configuration:

`Debug: Cell Engine`

Before launching the debugger, Visual Studio Code
automatically executes the Debug build task.

The debugger uses the stable executable:

```text
build/debug/cell_engine.exe
```

## Development Workflow

The project follows:

- GitHub Flow
- Conventional Commits
- Semantic Versioning

Changes should be developed in dedicated branches,
verified locally and integrated through pull requests.

## Current Limitations

- Windows-only build infrastructure.
- Experimental builds support individual C source files.
- Source snapshots do not include local header dependencies.
- Automated debugging is configured for the main project only.
- Initial CMake configuration is required before building.