<!---
This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.
-->

## How it works

**JPE-2.3 (`tt_um_jpe23`)** is a dual-engine, software-reprogrammable protocol emulator ASIC targeting the **IHP 130nm CMOS5L (`ihp-sg13cmos5l`)** process on the **Tiny Tapeout `ttihp27a`** 8×4 tile (`1724.16 × 710.64 µm`) at **60 MHz** (`16.67 ns`).

Each of the two independent **Protocol Execution Engines (PEE0, PEE1)** pairs a deterministic 16-bit micro-sequencer with a dedicated **512×16-bit IHP hard SRAM macro** (`RM_IHPSG13_1P_512x16_c2_bm_bist`, 1 KB per engine, 2 KB total), 16×8-bit TX/RX FIFOs with atomic back-to-back handshake, a 16-bit fractional **NCO** for cycle-accurate baud pacing, a **2-FF oversampled edge-history synchronizer** (`RX_HIST`) for glitch-free input sampling and edge detection, a **hardware programmable CRC-5/16/32** engine, and live **USB NRZI / bit-stuffing / SE0 override** and **IEEE 802.3 2-phase Manchester** line-coding hardware.

An **SPI Mode 0 Host Interface (`jpe_host`)** provides full-duplex register and SRAM access (host clock on `ui_in[0]`, active-low CS on `ui_in[1]`, MOSI/MISO multiplexed onto `uio[0:1]` whenever `HOST_CS_N = 0`).

### Supported & Verified Protocols (Reprogrammable via SRAM Firmware)
- **UART 8N1** (cycle-exact fractional NCO baud pacing, 0.00% error verified at 8 cyc/bit).
- **SPI Master Modes 0 & 3** (full-duplex MOSI/MISO with single-cycle side-set SCK).
- **I2C Master (Open-Drain)** with `START`, byte TX, genuine **slave clock stretching** (`WAIT_PIN` on SCL), ACK sampling, and `STOP`.
- **USB 1.1 Low-Speed** (differential D+/D-, NRZI, 6-ones bit-stuffing, live SE0 override on both data & OE, HW CRC-5/CRC-16).
- **10BASE-T Ethernet** (true 2-phase IEEE 802.3 Manchester encoding + bit-exact HW CRC-32 FCS `0x7C9CA35A`).

## How to test

1. **RTL Simulation**:
   ```bash
   cd test && make
   ```
   Runs all 8 self-checking Cocotb protocol tests (independent UART decoder, SPI Mode 0/3 full-duplex scoreboard, I2C open-drain + clock-stretching slave, USB NRZI/SE0/CRC-5/16, 10BASE-T Manchester + CRC-32, dual-engine concurrency, and 2-deep CALL/RET stack overflow flag).
2. **Gate-Level Simulation**:
   ```bash
   cd test && make GATES=yes
   ```
   Runs the exact same 8-test Cocotb suite against the post-PnR IHP SG13CMOS5L gate-level netlist (`gate_level_netlist.v`).
3. **Assembler**:
   ```bash
   python3 sw/jpe_asm.py --help
   ```
   Assembles human-readable JPE-2.3 protocol programs into 16-bit SRAM hex images.

## External hardware

Connect an SPI Mode 0 host controller (e.g. RP2040 on the Tiny Tapeout demoboard) to `ui[0]` (`HOST_SCK`), `ui[1]` (`HOST_CS_N`), `uio[0]` (`HOST_MOSI`), and `uio[1]` (`HOST_MISO`). Protocol lines connect directly to `uo[0:3,6:7]`, `ui[2:7]`, and `uio[0:7]` (add standard external pull-up resistors on `uio[0:1]` or `uio[4:5]` when emulating open-drain I2C).
