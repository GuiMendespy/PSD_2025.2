//--------------------------------------------------------------------------------------------------
//---------------------------------TESTES DISPLAY---------------------------------------------------
//--------------------------------------------------------------------------------------------------

`timescale 1ns/1ps

module display_tb;

    // Tipo básico para substituir o bcdPac_t
    typedef struct packed {
        logic [3:0] BCD0, BCD1, BCD2, BCD3, BCD4, BCD5;
    } bcdPac_t;

    // Sinais
    logic clk, rst;
    logic enable_o, enable_s;
    bcdPac_t bcd_oper, bcd_setup;
    logic [6:0] HEX0, HEX1, HEX2, HEX3, HEX4, HEX5;

    // Instancia o DUT
    display dut (
        .clk(clk),
        .rst(rst),
        .enable_o(enable_o),
        .enable_s(enable_s),
        .bcd_packet_operacional(bcd_oper),
        .bcd_packet_setup(bcd_setup),
        .HEX0(HEX0), .HEX1(HEX1), .HEX2(HEX2),
        .HEX3(HEX3), .HEX4(HEX4), .HEX5(HEX5)
    );

    // Clock 10ns
    always #5 clk = ~clk;

    initial begin
        // --------------------------
        // DUMP PARA WAVES
        // --------------------------
        $dumpfile("display_tb.vcd");
        $dumpvars(0, display_tb);
        // --------------------------

        // Inicialização
        clk = 0;
        rst = 1;
        enable_o = 0;
        enable_s = 0;

        // Valores iniciais do operacional
        bcd_oper.BCD0 = 4'hB;
        bcd_oper.BCD1 = 4'hB;
        bcd_oper.BCD2 = 4'hB;
        bcd_oper.BCD3 = 4'hB;
        bcd_oper.BCD4 = 4'hB;
        bcd_oper.BCD5 = 4'hB;

        // Valores iniciais do setup
        bcd_setup.BCD0 = 4'hB;
        bcd_setup.BCD1 = 4'hB;
        bcd_setup.BCD2 = 4'hB;
        bcd_setup.BCD3 = 4'hB;
        bcd_setup.BCD4 = 4'hB;
        bcd_setup.BCD5 = 4'hB;

        // Reset por 20ns
        #20 rst = 0;

        // Aguarda 40ns no estado "disponivel"
        #40;

        // Testa modo operacional
        enable_o = 1;
        #100;

        // Muda BCD no modo operacional
        bcd_oper.BCD0 = 4'h9;
        bcd_oper.BCD1 = 4'h8;
        bcd_oper.BCD2 = 4'h7;
        bcd_oper.BCD3 = 4'h6;
        bcd_oper.BCD4 = 4'h5;
        bcd_oper.BCD5 = 4'h4;
        #100;

        // Volta para disponível
        enable_o = 0;
        #60;

        // Testa modo setup
        enable_s = 1;
        #100;

        // Muda valores do setup
        bcd_setup.BCD0 = 4'hA;
        bcd_setup.BCD1 = 4'hB;
        bcd_setup.BCD2 = 4'h1;
        bcd_setup.BCD3 = 4'h2;
        bcd_setup.BCD4 = 4'h3;
        bcd_setup.BCD5 = 4'h4;
        #100;

        enable_s = 0;
        #50;

        $finish;
    end

endmodule