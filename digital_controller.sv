// SWYNEX VLSI Internship - Task 03
// Combinational controller inferred from the supplied practice-data.csv.
// Assumption: reset is active-high and has priority over enable.
module digital_controller (
    input  logic reset,
    input  logic enable,
    input  logic input_a,
    input  logic input_b,
    output logic output_y
);
    always_comb begin
        // Treat unknown/high-impedance controls or data as invalid and drive 0.
        if ((reset   === 1'b0) &&
            (enable  === 1'b1) &&
            (input_a === 1'b1) &&
            (input_b === 1'b1))
            output_y = 1'b1;
        else
            output_y = 1'b0;
    end
endmodule
