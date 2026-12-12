# Design note

## Scope

The design combines two digital-logic examples: a four-phase traffic controller and an independent modulo-N counter. Both use a rising-edge clock and synchronous active-low reset.

## Controller state sequence

| State | North/south | East/west | Next state |
|---|---|---|---|
| `NS_GREEN` | Green | Red | `NS_YELLOW` |
| `NS_YELLOW` | Yellow | Red | `EW_GREEN` |
| `EW_GREEN` | Red | Green | `EW_YELLOW` |
| `EW_YELLOW` | Red | Yellow | `NS_GREEN` |

Each state lasts exactly `PHASE_CYCLES` clock periods. The phase counter starts at zero. At the edge where it equals `PHASE_CYCLES - 1`, the controller clears the timer and advances to the next state. For `PHASE_CYCLES=1`, each phase advances every clock edge.

## Output encoding

Each road output is `{red, yellow, green}`:

| Indication | Bits |
|---|---|
| Red | `3'b100` |
| Yellow | `3'b010` |
| Green | `3'b001` |

The controller never intentionally drives green on both roads. The combinational default is all-red.

## Modulo-N counter

When enabled, `mod_n_counter` increments once per rising edge. It asserts `carry` for one cycle while wrapping from `MODULUS-1` to zero. When disabled, both count and carry hold their current values except that reset clears them. `WIDTH` defaults to the minimum width needed to represent values from zero through `MODULUS-1`.

## Reset and timing

Reset is synchronous and active low. It sets the controller to north/south green and clears its phase timer. The counter resets to zero and deasserts carry. The clock frequency determines real-time duration: `phase duration = PHASE_CYCLES / clock frequency`.

## Hardware note

This project is a classroom design. A practical traffic installation requires fail-safe output behavior, interlocks, verified timing, fault detection, and review against applicable standards.

