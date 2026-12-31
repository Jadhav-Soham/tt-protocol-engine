<!---
Datasheet text for the Programmable Protocol Engine.
-->

## How it works

This design is a tiny processor built for pin-level timing. It has 12 instructions that set output pins, wait an exact number of clock cycles, wait for an input pin, shift bits out of a data register, and shift bits in from a pin. Because every instruction takes one clock cycle (except DELAY n, which takes exactly n cycles), a serial protocol such as UART or SPI can be written as a short program instead of being built as a separate circuit.

In this first version the program is stored in a read-only memory inside the design: a UART transmitter that sends one byte at 868 clock cycles per bit. A later version will let a host load the program into a writable memory, so new protocols can be added after the chip is made.

## How to test

1. Reset the design (hold rst_n low, then release it).
2. Put a byte on ui[7:0].
3. Drive uio[5] (PIN_IN1, the trigger) high.
4. The byte is sent as a UART frame on uio[0] (PIN_OUT0): one low start bit, eight data bits with the least significant bit first, and one high stop bit. Every bit lasts 868 clock cycles.
5. Drive uio[5] low to get ready for the next byte.

The result pins uo[7:0] stay at zero with this program, because it never writes a result.

## External hardware

A UART receiver or a logic analyser on uio[0] to see the transmitted byte. No other hardware is needed.
