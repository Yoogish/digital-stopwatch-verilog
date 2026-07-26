# Digital Turn-Based Timing System (RTL Implementation)

## Overview
This repository contains the RTL design, implementation, and verification for a digital dual-timer system (modeled as a chess clock). The project evolved from a basic synchronous up-counter into a robust digital architecture capable of handling asynchronous physical hardware inputs, state management, and memory loading.

## Architecture & Features

- **Master Finite State Machine (FSM):** Controls turn logic, pause states, and game-over/timeout conditions between two competing timers.
- **Hardware-Realistic Input Conditioning:** Integrated 2-stage D-Flip-Flop synchronizers and debouncers to mitigate metastability from mechanical switches.
- **Programmable Down-Counters:** Custom timer modules featuring asynchronous dynamic loading to support Fischer time increments (+3 seconds per move).
- **Self-Checking Verification:** Developed a testbench utilizing automatic assertion-style checks to verify state transitions without relying purely on VCD waveform analysis.

## Module Breakdown
* `chess_clock_top.v`: Top-level integration module.
* `chess_fsm.v`: Combinational logic and sequential state management.
* `fischer_timer.v`: Core timing datapath and minute/second calculations.
* `debouncer.v`: Input signal conditioning.
* `seven_seg.v`: BCD-to-Seven Segment decoding logic.

## Tools
* **Verilog HDL**
* **Icarus Verilog** (Simulation and Verification)