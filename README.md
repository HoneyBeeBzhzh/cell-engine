# Cell Engine

An experimental terminal-based software graphics engine written in C, inspired by the demoscene.

## Overview

Cell Engine explores the implementation of 2D and 3D computer graphics using terminal character cells as logical pixels.

Graphics are computed in software and displayed through Unicode characters and ANSI/VT escape sequences using existing terminal emulators, rather than conventional graphical rendering APIs.

Beyond computer graphics, the project serves as a practical research platform for low-level programming, computer architecture, parallel computing, and performance optimization.

## Project Goals

### Computer Graphics

- Unicode-based character-cell rendering
- 24-bit RGB color support
- Framebuffer management
- 2D and 3D graphics primitives
- Vector and matrix operations
- Geometric transformations and projection
- Software rasterization
- Depth buffering and lighting

### Performance Engineering

- Scalar and multithreaded computation
- SIMD vectorization using SSE and AVX instruction sets
- Memory layout and cache optimization
- Compiler optimization analysis
- CPU topology and thread affinity experiments
- Rendering pipeline optimization
- Reproducible benchmarks and resource utilization analysis
- Comparative studies of different implementations

### Software Architecture

- Cross-platform Windows and Linux support
- Platform abstraction layer
- Minimal external dependencies
- Modular and reusable computational components
- Public graphics programming interface
- Declarative scene description
- Interactive terminal-based scene editor

## Design Principles

- Implement fundamental algorithms independently.
- Prefer correctness and readability before optimization.
- Measure performance before and after each optimization.
- Preserve portable scalar implementations as reference baselines.
- Separate computational logic from platform-specific operations.
- Rely on existing terminal emulators for character display.
- Develop features incrementally and document significant architectural decisions.

## Technologies

### Programming and Platform Interfaces

- C17
- Win32 Console API
- POSIX API
- Unicode
- ANSI/VT escape sequences
- SIMD intrinsics

### Development Infrastructure

- GCC / MinGW-w64
- CMake
- Ninja
- GDB
- Git

## Building

The current build infrastructure targets Windows using the MSYS2 UCRT64 toolchain.

### Requirements

- Git
- GCC with C17 support
- CMake 3.20 or newer
- Ninja

GDB and Visual Studio Code are recommended for development and debugging.

### Quick Start

Configure and build the Debug version:

```sh
cmake --preset debug
cmake --build --preset debug
```

The executable is available at:

```text
build/debug/cell_engine.exe
```

### Documentation

For detailed build instructions, Release configurations, build identification, artifact management, debugging, and experimental development, see the [Build and Development Guide](docs/BUILD.md).

## Development Roadmap

- [x] Project initialization
- [x] Build infrastructure and development environment
- [ ] Terminal initialization and configuration
- [ ] Unicode character-cell rendering
- [ ] Framebuffer implementation
- [ ] 2D graphics primitives
- [ ] Animation and performance metrics
- [ ] Linear algebra and 3D graphics
- [ ] Multithreaded computation
- [ ] SIMD and memory optimization
- [ ] Linux platform backend
- [ ] Scene description interface
- [ ] Interactive scene editor
- [ ] Performance benchmarks and comparative studies

## Project Status

Early-stage experimental and educational project.

The initial build infrastructure and development environment have been established, including Debug and Release configurations, Git-based build identification, experimental source compilation, and debugger integration.

Development is currently focused on establishing the Windows terminal platform foundation.

The features listed in the Project Goals section represent development goals rather than currently implemented functionality. The project is developed incrementally, with an emphasis on understanding the underlying software and hardware mechanisms.