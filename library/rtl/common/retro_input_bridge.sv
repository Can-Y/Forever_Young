// Common input bridge for the AX7020 retro menu.
//
// ABI13 is the legacy packed word: buttons [10:0], heartbeat bit 11,
// FULL bit 12.  ABI32 uses a separate 32-bit button word and an independent
// control word: control[0]=heartbeat, [1]=FULL, [2]=valid, [7:4]=version.
// The legacy output is derived from ABI32 when valid is set, so existing
// NES/GB/GBA slices keep their original wiring unchanged.
module retro_input_bridge (
    input  wire [12:0] legacy_word,
    input  wire [31:0] buttons32,
    input  wire [7:0]  control,
    output wire [31:0] buttons,
    output wire [12:0] legacy_out,
    output wire        heartbeat,
    output wire        full
);
    wire use32 = control[2] && (control[7:4] == 4'd2);

    assign buttons   = use32 ? buttons32 : {21'b0, legacy_word[10:0]};
    assign heartbeat = use32 ? control[0] : legacy_word[11];
    assign full      = use32 ? control[1] : legacy_word[12];
    assign legacy_out = {full, heartbeat, buttons[10:0]};
endmodule
