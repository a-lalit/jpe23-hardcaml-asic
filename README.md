# JPE-2.3 — Dual-Engine Reprogrammable Protocol Emulator ASIC

**Target:** Jane Street Protocol Emulator ASIC Competition — Tiny Tapeout `ttihp27a` (`ihp-sg13cmos5l`, `8×4` tiles = `1724.16 × 710.64 µm`, `60 MHz` / `16.67 ns`)  
**Top Module:** `tt_um_jpe23` | **License:** Apache-2.0

## Architecture Summary

| Block | Module | Key Hardware Capabilities |
|---|---|---|
| Top Wrapper | `src/project.v` | `tt_um_jpe23` Tiny Tapeout interface, 2-FF async-assert/sync-release reset synchronizer (`rst_sync_n`), dual `RM_IHPSG13_1P_512x16_c2_bm_bist` hard SRAMs, safe pin release on halt/soft-reset |
| Host SPI Slave | `src/jpe_host.v` | SPI Mode 0 register & SRAM loader (`HOST_CS_N` muxes `uio[0:1]`), dual TX/RX FIFO host bridge, `SYS_STATUS` (including per-engine `stack_ovf` flags) |
| Protocol Engine ×2 | `src/jpe_pee.v` | 16-bit deterministic ISA (`NOP`, `OUT`, `IN`, `WAIT_PIN`, `PUSH`, `PULL`, `JMP`, `SET`, `CALL`, `RET`, `CRC`, `SE0`), 16-bit fractional NCO pacing, 2-FF oversampled `RX_HIST`, 2-deep CALL stack with overflow flag, USB NRZI/bit-stuffing/live-SE0, 2-phase Manchester |
| Atomic FIFO ×4 | `src/jpe_fifo.v` | 16×8-bit synchronous FIFO with atomic same-cycle `PULL`/read-pointer commit (zero duplicate reads on back-to-back pulls) |
| Hardware CRC ×2 | `src/jpe_crc.v` | Bit-serial programmable CRC-5 (USB), CRC-16 (USB), and CRC-32 (IEEE 802.3 Ethernet) |

## Verification & Sign-Off Summary (JPE-2.3)

| Verification Stage | Tool / Flow | Result | Evidence |
|---|---|---|---|
| RTL Lint | Verilator `--lint-only` | **0 warnings / 0 errors** | `VERILATOR_JPE23_LINT_PASS` |
| RTL Functional Suite | Cocotb + Icarus Verilog (`make`) | **8 / 8 PASS** (`1,348,979.38 ns`) | `test/rtl_cocotb.log` |
| Gate-Level Simulation | Cocotb + Post-PnR Netlist (`make GATES=yes`) | **8 / 8 PASS** (`1,348,979.38 ns`) | `test/gl_cocotb.log` |
| Executable Spec / Invariants | Lean 4.14.0 (`formal/Jpe23Spec.lean`) | **Exit 0** (0 `sorry`, exact pinout & F1/F4/F6/F8 theorems) | `formal/lean4_verify.log` |
| Physical Implementation | OpenROAD on official `tt_block_8x4_pgvdd.def` | **0 DRT violations**, **0 `PDN-0110`**, **0 `TopMetal1`** | `pnr/openroad_jpe23.log` |
| Parasitic Extraction | OpenRCX (`IHP_rcx_patterns.rules`) | **7,475 nets extracted** (`pex/tt_um_jpe23.spef`) | `pnr/openroad_jpe23.log` |
| 3-Corner SPEF STA (`60 MHz`) | OpenSTA (`read_spef`) | **0 `max_fanout` violations** · **Slow:** `+2.291 ns` setup / `+0.311 ns` hold · **Typ:** `+7.777 ns` / `+0.157 ns` · **Fast:** `+10.925 ns` / `+0.069 ns` | `sta/sta_{slow,typ,fast}_spef_jpe23.rpt` |
| Power Grid & IR-Drop | OpenROAD PSM (`VGND` checked; `VPWR` chip-strap model) | `VGND` 100% connected, **0.0694 mV** worst-case IR drop | `pnr/openroad_jpe23.log` |
| Netgen LVS | Netgen (`flow/run_lvs_jpe23.py`) | **Circuits match uniquely** (7,701 active instances, 0 mismatches) | `lvs/lvs_jpe23.rpt` |
| KLayout BEOL DRC | KLayout 0.28.5 (`jpe23_sg13cmos5l_beol.drc`) | **0 violations, 0 errors**, `.lyrdb` saved cleanly | `drc/klayout_drc_jpe23.log`, `drc/jpe23_klayout_drc.lyrdb` |
| TT Structural Precheck | KLayout Python (`tt_precheck_structural.py`) | **PASS** (top cell, `prBoundary`, 43/43 pins, 0 `TopMetal1`, matching SRAM coords) | `drc/tt_precheck_structural.log` |
| Post-PEX SPICE | `ngspice-39` (`spice/run_jpe23_spice.py`) | **4 / 4 PASS** (all numerical assertions green, 0 NaN) | `spice/spice_jpe23_summary.log` |

### Transparent Scope Notes
1. **Official GitHub Actions Precheck (`tt-gds-action@ttihp27a`)**: This local environment runs KLayout `0.28.5` (BEOL DRC + Tiny Tapeout structural precheck). Full IHP FEOL/density DRC (`>= 0.29.11`) and official LibreLane `Project.ExtendPowerStripes` (`librelane_plugin_sram_pdn.py` + `odb_stripes.py` + `src/pdn_cfg.tcl`, all packaged in this repository) execute automatically when pushed to GitHub via `.github/workflows/gds.yaml`.
2. **SPICE Device Model**: Because Debian `ngspice-39` omits OSDI/OpenVAF (`PSP103`), `spice/run_jpe23_spice.py` wraps IHP's real `sg13cmos5l_stdcell.spice` subcircuits with calibrated BSIM4 Level-54 SS/TT/FF corners (`spice/ihp130_bsim4_corners.inc`).
3. **Lean 4 Scope**: `formal/Jpe23Spec.lean` formally proves architectural and invariant properties (FIFO atomicity, SE0 override, halt pin-release safety, 2-deep CALL stack overflow, and exact `tt_um_jpe23` pinout); RTL-to-gate correspondence is verified via full post-PnR Gate-Level Simulation (`8/8 PASS`) and Netgen LVS (`7,701` active instances matched uniquely).
