/*
 * Walking skeleton: the existing FPGA protocol engine wrapped in the Tiny Tapeout interface.
 * Pin map (temporary, for the first flow run):
 *   ui_in[7:0]    -> host_in  (byte read by PULL)
 *   uio_in[7:4]   -> in_pins  (in0 = MISO, in1 = trigger)
 *   uio_out[3:0]  <- out_pins (out0 = TX / CS, out1 = SCLK)   uio_oe[3:0] = 1
 *   uo_out[7:0]   <- host_out[11:4]  (SPI light value / result)
 */
`default_nettype none

module tt_um_soham_protocol_engine (
    input  wire [7:0] ui_in,    // dedicated inputs
    output wire [7:0] uo_out,   // dedicated outputs
    input  wire [7:0] uio_in,   // bidirectional pins: input path
    output wire [7:0] uio_out,  // bidirectional pins: output path
    output wire [7:0] uio_oe,   // bidirectional pins: output enable (1 = drive)
    input  wire       ena,      // always 1 when the design is selected
    input  wire       clk,
    input  wire       rst_n     // active low reset
);
    wire [3:0]  out_pins;
    wire [15:0] host_out;

    pio_engine eng (
        .clk      (clk),
        .rst      (~rst_n),
        .start_pc (6'd0),
        .in_pins  (uio_in[7:4]),
        .host_in  (ui_in),
        .out_pins (out_pins),
        .host_out (host_out)
    );

    assign uo_out  = host_out[11:4];
    assign uio_out = {4'b0000, out_pins};
    assign uio_oe  = 8'b0000_1111;

    // keep the linter quiet about unused signals
    wire _unused = &{ena, uio_in[3:0], host_out[15:12], host_out[3:0], 1'b0};
endmodule
