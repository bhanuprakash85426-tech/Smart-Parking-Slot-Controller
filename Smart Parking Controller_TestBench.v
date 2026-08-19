module smart_parking_controller_tb;

reg clk;
reg reset;
reg entry_sensor;
reg exit_sensor;

wire [2:0] occupied_slots;
wire [2:0] available_slots;
wire full;

smart_parking_controller uut (
    .clk(clk),
    .reset(reset),
    .entry_sensor(entry_sensor),
    .exit_sensor(exit_sensor),
    .occupied_slots(occupied_slots),
    .available_slots(available_slots),
    .full(full)
);

always #5 clk = ~clk;

initial begin

    clk = 0;
    reset = 0;
    entry_sensor = 0;
    exit_sensor = 0;

    #10;
    reset = 1;

    #10;
    entry_sensor = 1;
    #10;
    entry_sensor = 0;

    #10;
    entry_sensor = 1;
    #10;
    entry_sensor = 0;

    #10;
    entry_sensor = 1;
    #10;
    entry_sensor = 0;

    #10;
    entry_sensor = 1;
    #10;
    entry_sensor = 0;

    #10;
    exit_sensor = 1;
    #10;
    exit_sensor = 0;

    #10;
    $finish;

end

endmodule
