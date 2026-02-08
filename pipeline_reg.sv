module pipeline_reg #(
    parameter DATA_WIDTH = 32
)(
    input  logic                   clk,
    input  logic                   rst_n,

    input  logic                   in_valid,
    output logic                   in_ready,
    input  logic [DATA_WIDTH-1:0]  in_data,

    output logic                   out_valid,
    input  logic                   out_ready,
    output logic [DATA_WIDTH-1:0]  out_data
);

    logic [DATA_WIDTH-1:0] data_reg;
    logic                  valid_reg;

    assign in_ready  = !valid_reg || out_ready;
    assign out_valid = valid_reg;
    assign out_data  = data_reg;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            valid_reg <= 1'b0;
            data_reg  <= '0;
        end
        else begin
            case ({in_valid && in_ready, out_valid && out_ready})
                2'b10: begin
                    data_reg  <= in_data;
                    valid_reg <= 1'b1;
                end
                2'b01: begin
                    valid_reg <= 1'b0;
                end
                2'b11: begin
                    data_reg  <= in_data;
                    valid_reg <= 1'b1;
                end
                default: begin
                    valid_reg <= valid_reg;
                end
            endcase
        end
    end

endmodule
