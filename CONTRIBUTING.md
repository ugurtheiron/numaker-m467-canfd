# Contributing

Thanks for taking the time to look at this project. Bug reports, fixes and small improvements are welcome.

The project is Nuvoton's interrupt-driven CAN FD sample with one pin-mapping change, plus a GCC build (see the [README](README.md)). Please do not put the details of a security problem in a public issue; follow [SECURITY.md](SECURITY.md) instead. Everyone taking part is expected to follow the [Code of Conduct](CODE_OF_CONDUCT.md).

## Before you start

- For anything larger than a small fix, open an issue first so we can agree on the direction before you spend time on it.
- Running the program takes two NuMaker-IoT-M467 boards. You can contribute without them: if you only built your change, say so in your pull request.
- The [Status](README.md#status) section of the README says what has and has not been run on hardware.

## Build

You need `make`, `git` and the [Arm GNU Toolchain](https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads) (`arm-none-eabi-gcc`). [CI](.github/workflows/ci.yml) runs on `ubuntu-latest` and installs the toolchain like this:

```bash
sudo apt-get update
sudo apt-get install -y --no-install-recommends gcc-arm-none-eabi libnewlib-arm-none-eabi
```

Then, from the repository root:

```bash
make bsp
make
```

`make bsp` fetches the needed parts of Nuvoton's M460 BSP (v3.00.005) from GitHub into `m460bsp/`; you only need it once. If you already have the BSP, skip that step and run `make BSP=/path/to/m460bsp`. The output goes to `build/`.

The Makefile does not track changes to headers or compiler flags, so run `make clean` after switching BSP or editing the flags.

## Check your change

There is no test suite and no linter. After building, CI checks the image with:

```bash
arm-none-eabi-nm build/m467-canfd.elf | grep -E ' T CANFD00_IRQHandler$'
test -s build/m467-canfd.bin
```

The first command confirms that the image holds the CAN FD0 interrupt handler and not the weak default one. It assumes `CANFD_MODULE` in `src/main.c` stays `0`.

Before you push:

- Make sure the build and both checks succeed.
- The build already prints `-Wformat` warnings from `src/main.c` and the BSP's `retarget.c`. Do not add new warnings.
- Say whether you ran the image on a board. If you did, describe the wiring, how you flashed it and what the serial terminal showed. If you only built it, say that.

## Code style

- Follow [.editorconfig](.editorconfig): UTF-8, LF line endings, a final newline, no trailing whitespace (except in Markdown), 4 spaces for C, 2 for YAML and tabs for `Makefile` recipes.
- Match the style of the surrounding code and do not reformat lines you did not change, so the difference from Nuvoton's sample stays easy to read.

## Commit messages and pull requests

Write a short summary line in the imperative mood, for example `Clarify frame format and serial setup`. A [Conventional Commits](https://www.conventionalcommits.org/) prefix such as `fix:` or `docs:` is welcome.

1. Fork the repository and create a branch from `main`.
2. Keep the pull request small and focused, with one logical change per commit.
3. Fill in the pull request template: what changed, why, and how you tested it.
4. Make sure CI is green. A maintainer reviews the change and may ask for edits.

## Reporting issues

Use [GitHub Issues](https://github.com/ugurtheiron/numaker-m467-canfd/issues/new/choose) and pick the bug report or feature request form. For a bug, the toolchain version, the exact command and the compiler or serial output matter most.

## License of contributions

This project is licensed under [Apache-2.0](LICENSE), and your contribution is released under the same license. `src/main.c` is based on Nuvoton's sample code, so:

- Keep Nuvoton's copyright header and the SPDX line in `src/main.c`, and keep [NOTICE](NOTICE).
- If you change `src/main.c`, add what you changed to the "Modified" note at the top of the file.
- If you bring in code from somewhere else, make sure its license allows it here, keep its notices and say where it came from.
