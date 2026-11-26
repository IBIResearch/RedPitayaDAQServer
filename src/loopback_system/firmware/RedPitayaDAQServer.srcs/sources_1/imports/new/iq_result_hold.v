module iq_result_hold (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF S_AXIS, ASSOCIATED_RESET aresetn" *)
    input  wire        aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire        aresetn,

    (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *)
    input  wire [47:0] s_axis_tdata,
    (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *)
    input  wire        s_axis_tvalid,

    output wire [95:0] sts_data
);

    reg [23:0] amplitude = 24'd0;
    reg [23:0] phase     = 24'd0;
    reg [31:0] count     = 32'd0;

    always @(posedge aclk) begin
        if (!aresetn) begin
            amplitude <= 24'd0;
            phase     <= 24'd0;
            count     <= 32'd0;
        end else if (s_axis_tvalid) begin //hold the valid data
            amplitude <= s_axis_tdata[23:0];
            phase     <= s_axis_tdata[47:24];
            count     <= count + 32'd1;
        end
    end

    assign sts_data = { count,
                        {{8{phase[23]}},     phase},
                        {{8{amplitude[23]}}, amplitude} };

endmodule