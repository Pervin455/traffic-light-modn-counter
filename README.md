# Traffic Light Controller + Mod-N Counter

A small, parameterized SystemVerilog capstone project. It models a two-road intersection with a four-state finite-state machine and includes an independent modulo-N counter.

## Features

- North/south and east/west traffic phases with green and yellow intervals.
- A one-hot red/yellow/green output for each road.
- Configurable phase length in clock cycles.
- Synchronous active-low reset.
- Reusable modulo-N counter that wraps from `MODULUS - 1` to zero.
- A design note documenting the state sequence, output encoding, timing, and hardware assumptions.

## Files

- `rtl/mod_n_counter.sv` — parameterized modulo-N counter.
- `rtl/traffic_light_controller.sv` — four-state intersection controller.

- `docs/design.md` — design decisions, state table, timing, and hardware notes.

## Interface assumptions

- `clk` is the system clock.
- `rst_n` is synchronous and active low.
- The controller starts in the north/south green phase after reset.
- `PHASE_CYCLES` is the number of rising edges spent in each phase and must be at least 1.
- The output bit order is `{red, yellow, green}` for each road.
- This is a teaching design, not a road-certified safety controller. A real installation needs hardware-level fault handling, timing validation, and applicable engineering review.

## Synthesis

The RTL uses synthesizable constructs. Set `PHASE_CYCLES` to a value appropriate for the target clock; the value is measured in clock cycles, not seconds. For example, at 50 MHz, 50,000,000 cycles is one second.

## Suggested repository description

`SystemVerilog traffic-light FSM and reusable parameterized modulo-N counter with design documentation.`


