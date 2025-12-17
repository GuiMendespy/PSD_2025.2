//--------------------------------------------------------------------------------------------------
//---------------------------------TESTES DECODIFICADOR DE TECLADO----------------------------------
//--------------------------------------------------------------------------------------------------

`timescale 1ms/1us

module decodificador_tb;

    logic clk, rst, enable;
    logic [3:0] col_matriz;
    logic [3:0] lin_matriz;
    senhaPac_t digitos_value;
    logic digitos_valid;
  logic [12:0] cont;

    decodificador_de_teclado dut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .col_matriz(col_matriz),
        .lin_matriz(lin_matriz),
        .digitos_value(digitos_value),
        .digitos_valid(digitos_valid)
    );

  	always #0.5 clk = ~clk;
  	
    initial begin
      	$dumpfile("decodificador_tb.vcd");
        $dumpvars(0);

        clk = 0;
        rst = 1;
        enable = 1;
      	cont = 0;
        col_matriz = 4'b1111;

        #10

        rst = 0;

      	#10

        while (lin_matriz != 'b0111) #0.1;
      	cont = 0;
        col_matriz = 'b0111;
      while(digitos_value[3:0] != 'h1) #1 cont++;
      $display("recebido: %20h, esperado: %d, tempo: %d", digitos_value, 'h1, cont);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b0111) #0.1;
        col_matriz = 'b1011;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h2);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b0111) #0.1;
        col_matriz = 'b1101;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h3);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1011) #0.1;
        col_matriz = 'b0111;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h4);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1011) #0.1;
        col_matriz = 'b1011;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h5);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1011) #0.1;
        col_matriz = 'b1101;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h6);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1101) #0.1;
        col_matriz = 'b0111;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h7);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1101) #0.1;
        col_matriz = 'b1011;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h8);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1101) #0.1;
        col_matriz = 'b1101;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h9);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1110) #0.1;
        col_matriz = 'b1101;
        #105
        $display("recebido: %20h, esperado: #", digitos_value);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1110) #0.1;
        col_matriz = 'b1011;
        #105
      $display("recebido: %20h, esperado: %d", digitos_value, 'h0);
        col_matriz = 'b1111;

      	#10

        while (lin_matriz != 'b1110) #0.1;
        col_matriz = 'b0111;
        #105
        $display("recebido: %20h, esperado: *", digitos_value);
        col_matriz = 'b1111;
      	cont = 0;

        
      while(digitos_value[3:0] != 'hE) #1 cont++;
  
      $display("tempo até bipar de ausente: %d", cont);
        $finish;
    end

endmodule
