# JPE-2.3 (`tt_um_jpe23`) — Hardcaml Dual-Engine Reprogrammable Protocol Emulator ASIC

[![GDS + Precheck + GL Sim](https://github.com/a-lalit/jpe23-hardcaml-asic/actions/workflows/gds.yaml/badge.svg)](https://github.com/a-lalit/jpe23-hardcaml-asic/actions/workflows/gds.yaml)
[![RTL Tests](https://github.com/a-lalit/jpe23-hardcaml-asic/actions/workflows/test.yaml/badge.svg)](https://github.com/a-lalit/jpe23-hardcaml-asic/actions/workflows/test.yaml)
[![Docs](https://github.com/a-lalit/jpe23-hardcaml-asic/actions/workflows/docs.yaml/badge.svg)](https://github.com/a-lalit/jpe23-hardcaml-asic/actions/workflows/docs.yaml)

**Submission for the [Jane Street Protocol Emulator ASIC Competition](https://blog.janestreet.com/protocol-emulator-asic-competition/)**  
**Process & Shuttle:** IHP 130nm CMOS5L (`ihp-sg13cmos5l`) · Tiny Tapeout `ttihp27a` · **8×4 tiles** (`1724.16 × 710.64 µm`) · **60 MHz** (`16.67 ns`)  
**HDL:** Written from scratch in **[Hardcaml](https://hardcaml.org/)** (OCaml) → synthesized to Verilog (`src/tt_um_jpe23_hardcaml.v`)  
**Interactive 3D GDS Viewer:** [a-lalit.github.io/jpe23-hardcaml-asic](https://a-lalit.github.io/jpe23-hardcaml-asic/) · **License:** Apache-2.0

---

## 1. Design Philosophy: Why Dual Deterministic Protocol Engines + Hard SRAM?

Emulating wire-level digital protocols in silicon faces a classic trade-off:
- **Fixed-function peripherals** hit wire timing effortlessly, but cannot adapt to protocols the designer did not anticipate.
- **General-purpose CPUs (e.g., RISC-V)** are flexible, but burn cycles on instruction fetch/branch jitter, lack single-cycle pin side-setting, and struggle with deterministic 1.5 Mbps NRZI bit-stuffing or 10BASE-T Manchester half-bit transitions at 60 MHz.

**JPE-2.3** takes a third path inspired by deterministic bit-level I/O processors (like RP2040 PIO), scaled up to exploit the full **8×4 Tiny Tapeout tile budget**:
1. **Two Independent Protocol Execution Engines (`PEE0`, `PEE1`)**, each paired with a dedicated **512×16-bit IHP hard SRAM macro** (`RM_IHPSG13_1P_512x16_c2_bm_bist`, **2 KB** total on-chip instruction storage). Both engines run concurrently with zero bus contention and can communicate directly via an 8-bit inter-engine mailbox (`MBOX`) for full-duplex TX/RX or live protocol bridging.
2. **Cycle-Exact Execution + Fractional NCO Pacing**: Every instruction executes in an exact, known number of cycles (plus an inline 0–7 cycle delay or 1–3 bit **side-set** pin control). Enabling `cfg_reg[13]` gates execution with a **16-bit fractional NCO** (`clkdiv_inc`), allowing arbitrary baud rates (UART, 1.5 Mbps USB, CAN, 1-Wire) while an edge-latching synchronizer (`RX_HIST`) guarantees narrow input pulses between NCO ticks are never missed.
3. **Composable Hardware Protocol Primitives**: Rather than hardcoding complete protocol controllers, each engine exposes composable primitives that firmware can mix and match for *unanticipated* protocols:
   - **Open-drain / tri-state `PINDIRS` control** + **hardware bus collision detection (`JMP COLL`)** (serves I²C arbitration, CAN 2.0A non-destructive wired-AND arbitration, and 1-Wire).
   - **Software-programmable 32-bit CRC / LFSR engine** (`crc_poly`, `crc_seed`, `crc_width`) supporting arbitrary reflected polynomials (USB CRC-5, USB CRC-16, IEEE 802.3 CRC-32, Modbus/CCITT, etc.).
   - **Auto-repeating bit-stuffer + NRZI / 2-phase Manchester line coder** (automatically stalls `PC` and `OSR` on stuffed `0` slots so firmware loops stay clean and exact).
   - **16×8-bit atomic TX/RX FIFOs** per engine (4 FIFOs total) with zero-bubble back-to-back `PULL`/`PUSH` pointer commit.

---

## 2. Architecture & Micro-Architecture

```
                          SPI Mode 0 Host (RP2350 / MCU)
                     ui[0]=SCK, ui[1]=CS_N, uio[0:1]=MOSI/MISO
                                       │
                        ┌──────────────▼──────────────┐
                        │   jpe_host (Register File,  │
                        │   SRAM Loader, FIFO Bridge) │
                        └──────┬───────────────┬──────┘
               ┌───────────────▼────┐     ┌────▼───────────────┐
               │  SRAM0 (512×16 b)  │     │  SRAM1 (512×16 b)  │
               │ IHP Hard Macro FS  │     │ IHP Hard Macro FS  │
               └─────────┬──────────┘     └─────────┬──────────┘
                         │                          │
        ┌────────────────▼────────┐   MBOX  ┌───────▼────────────────┐
        │   PEE0 (16-bit Core)    │◄───────►│   PEE1 (16-bit Core)   │
        │ • 16b Fractional NCO    │         │ • 16b Fractional NCO   │
        │ • 32b Prog CRC + Stuff  │         │ • 32b Prog CRC + Stuff │
        │ • NRZI / Manch / SE0    │         │ • NRZI / Manch / SE0   │
        │ • 2-Deep CALL Stack     │         │ • 2-Deep CALL Stack    │
        │ • 16×8 TX & RX FIFOs    │         │ • 16×8 TX & RX FIFOs   │
        └────────────┬────────────┘         └───────────┬────────────┘
                     ▼                                  ▼
           uo[0:3,7], ui[2:7], uio[4:5]       uo[4:6], ui[2:7], uio[6:7]
```

### Hardcaml Source Organization (`hardcaml/lib/`)

| File | Responsibility |
|---|---|
| `hardcaml/lib/tt_um_jpe23.ml` | Top-level `tt_um_jpe23` wrapper, 2-FF async-assert/sync-release reset synchronizer, dual `RM_IHPSG13_1P_512x16_c2_bm_bist` hard SRAM instantiation, per-engine `SE0` & `COLL` detectors, 0-cycle safe OE release on halt |
| `hardcaml/lib/jpe_host.ml` | SPI Mode 0 register & streaming SRAM loader, per-engine `cfg_reg`, `clkdiv_inc`, `crc_poly`, `crc_seed`, TX/RX FIFO bridge, `SYS_STATUS` (including per-engine `stack_ovf` flags) |
| `hardcaml/lib/jpe_pee.ml` | 16-bit deterministic Protocol Execution Engine (ISA decoder, side-set/delay engine, fractional NCO, 2-deep CALL/RET stack with safe overflow preservation, NRZI/Manchester line coder) |
| `hardcaml/lib/jpe_fifo.ml` | 16×8-bit synchronous FIFO with atomic same-cycle `PULL`/read-pointer commit |
| `hardcaml/lib/jpe_crc.ml` | Bit-serial software-programmable 32-bit CRC/LFSR + 6-ones bit-stuffing detector |

---

## 3. 16-Bit Deterministic ISA Reference

Every instruction is 16 bits wide (`[15:13]` = opcode, `[12:10]` = `side_dly` shared across 0–3 side-set pins and 0–7 delay cycles depending on `cfg_reg[1:0]`):

| Opcode | Mnemonic | Function |
|---|---|---|
| `000` | `JMP / CALL` | Conditional 9-bit jump or 2-deep `CALL` (`ALWAYS`, `!X`, `X--`, `!Y`, `Y--`, `PIN`, `SE0`, `COLL`) |
| `001` | `WAIT` | Stall until `PIN`, `EDGE` (latched across NCO stalls), `DPLL`, or `SE0` matches polarity |
| `010` | `IN` | Shift 1 bit into `ISR` from `PINS`, `X`, `Y`, `CRC`, `RX_HIST`, or `SDA` (optional `crc` & line-decode) |
| `011` | `OUT` | Shift 1 bit from `OSR` to `PINS`, `PINDIRS` (open-drain `oe = ~bit`), `X`, `Y`, or `PC` (optional `crc` & NRZI/Manchester/auto-stuff) |
| `100` | `PUSH / PULL` | Atomic TX/RX FIFO transfer or CRC byte readback (`sel = 2..5` loads `CRC[7:0..31:24]`) |
| `101` | `ALU / RET` | Bitwise ops (`MOV`, `INV`, `XOR`, `AND`, `INC`, `DEC`, `BITREV`) across `X`, `Y`, `ISR`, `OSR`, `PINS`, `CRC`, `MBOX`, or `RET` |
| `110` | `SET` | Immediate 5-bit write to `PINS`, `PINDIRS`, `X`, `Y`, `IRQ`, or `BIDIR` |
| `111` | `CFG` | Single-cycle control strobe (`CRC_INIT`, `DPLL_SNAP`, `STUFF_CLR`, `NRZI_CLR`, `MANCH_SET`) |

---

## 4. Demonstrated Protocols (8 Protocols Verified — Including 3 Unanticipated Protocols)

All **11 self-checking Cocotb tests** run against both RTL (`test.yaml`) and the official post-PnR gate-level netlist (`gl_test` in `gds.yaml`) with independent wire-level protocol decoders:

| Test | Protocol | Category | Verified Wire-Level Behavior |
|---|---|---|---|
| `T1` | Host SPI / SRAM / Safe Halt | Infrastructure | Reset sync, SPI Mode 0 R/W, SRAM readback, 0-cycle OE release on halt (even under active SE0) |
| `T2` | Atomic 16×8 FIFOs | Infrastructure | Back-to-back zero-bubble `PULL` (`[0x11, 0x33, 0x44]`) & full-boundary drain |
| `T3` | **UART 8N1** | Baseline | Cycle-exact `b"JS27"` (0.00% baud error), NCO-paced `0x55` (`32 cyc/bit`), NCO-latched `WAIT EDGE` |
| `T4` | **SPI Modes 0 & 3** | Baseline | Full-duplex `MOSI=0xA5` / `MISO=0x3C` across 8/8 SCK edges with single-cycle side-set SCK |
| `T5` | **I²C Master** | Baseline | Open-drain `START`, byte `0x5A`, **18-cycle slave clock stretching**, ACK=`0`, `STOP` |
| `T6` | **USB 1.1 Low-Speed** | Stretch Goal | LS `J`-idle (`D+=0, D-=1`), SYNC+PID+payload+on-wire CRC-16, **15 NRZI toggles with hardware auto-stuffing**, 2-bit SE0 EOP, live SE0, HW CRC-5 (`0x02`) & CRC-16 (`0x94EB`) |
| `T7` | **10BASE-T Ethernet** | Stretch Goal | NLP pulse + true **2-phase IEEE 802.3 Manchester** payload & on-wire 4-byte CRC-32 FCS (`0x7C9CA35A`, 94 toggles) |
| `T8` | Dual-Engine Concurrency | Architecture | Independent `PEE0`/`PEE1` SE0 isolation + 2-level `CALL`/`RET` & safe post-overflow stack unwind |
| `T9` | **IEEE 1149.1 JTAG TAP** | **Unanticipated (Firmware Only)** | Full TAP FSM traversal (`TLR → IDLE → SELECT_DR → CAPTURE_DR → SHIFT_DR → EXIT1_DR → UPDATE_DR → IDLE`), full-duplex `TDI=0xA5` / `TDO=0x5C` using `ss_bits=2` (`TCK`+`TMS`) — **zero JTAG hardware** |
| `T10` | **Dallas/Maxim 1-Wire** | **Unanticipated (Firmware Only)** | Open-drain Reset pulse + slave Presence detect + LSB-first Write (`0xCC` `SKIP ROM`) + Read (`0x42`) — **zero 1-Wire hardware** |
| `T11` | **CAN 2.0A Arbitration** | **Unanticipated (Firmware Only)** | Wired-AND Dominant/Recessive SOF + 8-bit ID (`0x55`) + **live hardware collision detection (`JMP COLL`)** releasing bus immediately on higher-priority Dominant collision at bit 1 — **zero CAN hardware** |

---

## 5. Official Tiny Tapeout Sign-Off & Verification Proof

| Verification Stage | Flow / Tool | Result |
|---|---|---|
| **Official GDSII Harden + LVS** | `TinyTapeout/tt-gds-action@ttihp27a` (LibreLane + Netgen) | **PASS** — `Flow complete.`, `0` DRT, `0` disconnected pins, `Circuits match uniquely.` |
| **Official Shuttle Precheck** | `TinyTapeout/tt-gds-action@ttihp27a` (KLayout IHP-SG13CMOS5L) | **PASS** — 4,262,980 polygons (`1,225,257.06 µm²`), full FEOL/BEOL/forbidden-layer/pin/boundary DRC clean |
| **Official Gate-Level Sim** | `TinyTapeout/tt-gds-action/gl_test@ttihp27a` (Icarus + Cocotb) | **PASS** — All Cocotb tests passing on post-PnR gate-level netlist |
| **RTL Lint & Simulation** | Verilator `--lint-only -Wall` + Hardcaml `Cyclesim` + Cocotb | **0 warnings**, **11/11 Cocotb PASS**, **3/3 Cyclesim PASS** |
| **Formal Invariants** | Lean 4 (`formal/Jpe23Spec.lean`) | **Exit 0** (`0 sorry` — FIFO atomicity, SE0 override, halt pin-release safety, 2-deep CALL stack overflow) |
| **Post-PEX SPICE** | `ngspice` on extracted netlist (SS/TT/FF corners) | **4/4 PASS** (0 NaN, verified rail & delay margins) |

---

## 6. Reproducibility

```bash
# 1. List and dump assembled protocol firmwares (14 built-in programs)
python3 sw/jpe_asm.py list
python3 sw/jpe_asm.py dump jtag_tap --format hex

# 2. Run all 11 self-checking Cocotb RTL tests
cd test && make && python3 -m cocotb_tools.check_results results.xml

# 3. Run post-PnR Gate-Level Simulation (requires gate_level_netlist.v from GDS run)
cd test && make GATES=yes
```

### Capability Boundaries
- **Supported without RTL changes**: UART, SPI (Modes 0–3), I²C (w/ clock stretching), USB 1.1 Low-Speed, 10BASE-T Ethernet (MAC/Manchester/FCS), JTAG, SWD, 1-Wire, CAN (digital framing & arbitration), PS/2, WS2812B, I²S, MDIO, LIN, DMX512, RS-485/Modbus, HDLC/SDLC.
- **Physical / architectural limits**: Protocols requiring >10–15 Mbps serial rates or analog SerDes PHYs (USB Full-Speed RX, USB 2.0 HS, 100BASE-TX, HDMI/PCIe) exceed Tiny Tapeout's 60 MHz clock and digital-only pads; analog voltage swings (Ethernet magnetics, CAN differential transceiver, RS-232 ±12 V) require standard external transceivers; large-frame autonomous stacks (full TCP/IP) stream payload bytes from the host RP2350 over SPI.
