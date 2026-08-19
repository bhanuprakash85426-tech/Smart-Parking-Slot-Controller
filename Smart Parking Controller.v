module smart_parking_controller(
    input clk,
    input reset,
    input entry_sensor,
    input exit_sensor,

    output reg [2:0] occupied_slots,
    output reg [2:0] available_slots,
    output reg full
);

always @(posedge clk or negedge reset) begin

    if (!reset) begin
        occupied_slots <= 3'd0;
    end

    else begin

        if (entry_sensor && !exit_sensor) begin
            if (occupied_slots < 3'd4)
                occupied_slots <= occupied_slots + 3'd1;
        end

        else if (exit_sensor && !entry_sensor) begin
            if (occupied_slots > 3'd0)
                occupied_slots <= occupied_slots - 3'd1;
        end

    end
end

always @(*) begin

    available_slots = 3'd4 - occupied_slots;

    if (occupied_slots == 3'd4)
        full = 1'b1;
    else
        full = 1'b0;

end

endmodule
