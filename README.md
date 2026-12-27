# numaker-m467-canfd

[![CI](https://github.com/ugurtheiron/numaker-m467-canfd/actions/workflows/ci.yml/badge.svg)](https://github.com/ugurtheiron/numaker-m467-canfd/actions/workflows/ci.yml)

CAN FD between two [NuMaker-IoT-M467](https://www.nuvoton.com/board/numaker-iot-m467/) boards (Nuvoton M467, Arm Cortex-M4F, 200 MHz), using the CAN FD transceiver that is already on the board.

It is Nuvoton's interrupt-driven CAN FD sample with one change, plus a GCC build that runs in CI.

## Why this exists

The sample in Nuvoton's M460 BSP puts CAN FD0 on **PC4 / PC5**. On the NuMaker-IoT-M467, the on-board transceiver (TCAN337G) is wired to **PJ10 / PJ11**. The unmodified sample builds for this board, but its CAN signals do not go to that transceiver or to the CANH / CANL connector.

| Signal | BSP sample | NuMaker-IoT-M467 |
|---|---|---|
| CAN0_RXD | PC4 | **PJ11** |
| CAN0_TXD | PC5 | **PJ10** |

Source: *NuMaker-IoT-M467 User Manual*, Rev 1.00, section 6.2.8 "CAN FD Transceiver".

The second commit in this repository shows the exact change.

## What it does

- Standard 11-bit and extended 29-bit identifiers; every frame is a CAN FD frame with bit-rate switching and a payload of 8 to 64 bytes
- 1 Mbit/s nominal bit rate, 4 Mbit/s data bit rate
- Acceptance filters send matching frames to RX FIFO 1; everything else is rejected
- The receive interrupt reads the FIFO; a serial menu on UART0 selects master or slave

## Build

You need `make`, `git` and the [Arm GNU Toolchain](https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads) (`arm-none-eabi-gcc`).

```bash
make bsp    # fetch the needed parts of Nuvoton's BSP, v3.00.005
make        # build/m467-canfd.bin and .hex
```

Already have the BSP? Use `make BSP=/path/to/m460bsp`.

## Run

1. Flash the same image to both boards, for example with Nuvoton's NuMicro ICP Programming Tool.
2. Connect CANH to CANH and CANL to CANL.
3. Turn on the VCOM switches of the on-board Nu-Link2-Me (ICESW2, positions 1 and 2), then open a serial terminal on each board: 115200 baud, 8N1.
4. Press `1` on the receiving board, then `0` on the sending board.
5. On the sender, press `1` to `8` to send a frame. The receiver prints its ID and data, and stops after eight frames.

## Status

I made the pin change with Keil MDK during a Nuvoton workshop in June 2026. The GCC build came later: CI checks that it compiles and links, but **the GCC image has not been run on hardware yet**, and this repository has no hardware test log.

## License

[Apache-2.0](LICENSE). `src/main.c` is based on Nuvoton's sample code; see [NOTICE](NOTICE). This is not an official Nuvoton project.
