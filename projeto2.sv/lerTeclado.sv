module debounce_teclado(
    input 	logic		clk,
    input	logic		rst,
    input 	logic		valid_prov,
    output 	logic 		valid
);

    enum logic [2:0] {L1, L2, L3, L4, MS} estado;
    
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            valid_prov <= 0;
        end
    end

endmodule
