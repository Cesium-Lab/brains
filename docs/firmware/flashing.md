# JTAG

- Stands for "Joint Test Action Group" (the group that made it)
- Hardware debugging interface/protocol
  - Debug port and serial communication (similar to [SWD](https://community.silabs.com/s/article/serial-wire-debug-swd-x?language=en_US))
- Basically directly accesses all pins, so can freeze, read, write, etc.
- Flashes to memory directly (no need for bootloader)
  - (In general, bypasses code execution)
- Test PCB connectivity
- Loading [bitstreams](https://lastweek.io/fpga/bitstream/) for FPGAs

## History
- **1985** - Joint Test Action Group formed in 1985
  - To provide a "pins-out" view of 
- **1990** - Standardized by IEEE in 1149.1-1990 (*Standard Test Access Port and Boundary-Scan Architecture*)



## Hardware
- Communicates Over 4 pins
  - `TDI` - Test Data In
    - Only 1 line, so *serial* protocol
  - `TDO` - Test Data Out
  - `TCK` - Test Clock
  - `TMS` - Test Mode Select
  - `TRST` (optional) - Test Reset
    - To test reset logic without cutting power

## Resources 
- [Wiki](https://en.wikipedia.org/wiki/JTAG)
- 
<!-- 

Debugging - halt execution, step through instructions, inspect registers and memory. This is what you'd use with OpenOCD + GDB on an STM32.
Flashing firmware - program flash memory directly, no bootloader needed.
Boundary scan - test PCB connectivity (is pin X actually connected to the right net?)
FPGA programming - loading bitstreams is almost always done over JTAG.

The mental model: Think of it as a shift register that wraps around all the I/O pins of a chip. You can freeze the chip, read/write every pin state, and peek inside the core. It's how your IDE's "debug" button actually works at the hardware level.
On STM32s you've probably seen SWD (2-wire subset of the same idea) which is the more common embedded alternative. JTAG and SWD share the same debug access port architecture, SWD is just leaner. -->