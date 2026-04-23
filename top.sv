module top #(
    parameter int unsigned CLK_HZ          = 50_000_000,
    parameter int unsigned I2C_HZ          = 100_000,
    parameter int unsigned TOF_SENSOR_KIND = 0
) (
    input  wire       CLK,
    input  wire [3:0] KEY_SW,

    output logic [3:0] LED,
    output wire  [7:0] SEG,
    output wire  [3:0] DIG,

    inout  wire       i2c_scl,
    inout  wire       i2c_sda
);
localparam signed [8:0] DRIVE_SPEED = 9'sd50;
wire[15:0] dist_;
logic[7:0] mt1;
assign mt1 = dist_[10:2];
wire[7:0] mt2 = dist_[10:2];
wire[7:0] mt3 = dist_[10:2];
wire[7:0] mt4 = 0;


rover_ctrl rv(
    .CLK(CLK),
    .KEY_SW(KEY_SW),

    .LED(LED),
    .SEG(SEG),
    .DIG(DIG),
	 .distance(dist_),
	 
	 
	 .motor_1_speed(mt1),
	 .motor_2_speed(mt2),
	 .motor_3_speed(mt3),
	 .motor_4_speed(mt4),

    .i2c_scl(i2c_scl),
    .i2c_sda(i2c_sda)
);

endmodule 
