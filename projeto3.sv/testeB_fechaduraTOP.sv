//--------------------------------------------------------------------------------------------------
//--------------------------------------TESTES FECHADURA TOP-----------------------------------------
//--------------------------------------------------------------------------------------------------

`timescale 1ms/1us

module FechaduraTop_tb;

  // Entradas
  logic clk;
  logic rst;
  logic sensor_de_contato;
  logic botao_interno;
  logic botao_bloqueio;
  logic botao_config;
  logic [3:0] matricial_col;

  // Saídas
  logic [3:0] matricial_lin;
  logic [6:0] dispHex0, dispHex1, dispHex2, dispHex3, dispHex4, dispHex5;
  logic tranca, bip;

  // Clock 1 kHz
  initial begin
    clk = 0;
    forever #0.5 clk = ~clk;
  end

  // DUT
  FechaduraTop dut (
    .clk(clk),
    .rst(rst),
    .sensor_de_contato(sensor_de_contato),
    .botao_interno(botao_interno),
    .botao_bloqueio(botao_bloqueio),
    .botao_config(botao_config),
    .matricial_col(matricial_col),
    .matricial_lin(matricial_lin),
    .dispHex0(dispHex0),
    .dispHex1(dispHex1),
    .dispHex2(dispHex2),
    .dispHex3(dispHex3),
    .dispHex4(dispHex4),
    .dispHex5(dispHex5),
    .tranca(tranca),
    .bip(bip)
  );

  // --------------------------------------
  // TESTE SIMPLES SEM TASKS
  // --------------------------------------
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0);

    // Inicialização
    rst = 1;
    sensor_de_contato = 0;
    botao_interno = 0;
    botao_bloqueio = 0;
    botao_config = 0;
    matricial_col = 4'b1111;

    // Solta reset
    #5000;
    rst = 0;

    // Pressiona botão interno
    botao_interno = 1;
    #105;
    botao_interno = 0;
    #100;

    // Ativa sensor de contato
    sensor_de_contato = 1;
    #100;

    // Entra em modo configuração
    botao_config = 1;
    #100;
    botao_config = 0;
    #100;

    // -----------------------------
    // DIGITAÇÃO DA SENHA
    // -----------------------------
    // Repetindo 4 vezes a mesma tecla, SEM task

    // --- Tecla 1 ---
    while (matricial_lin != 4'b0111) #0.1;
    matricial_col = 4'b0111;
    #105;
    matricial_col = 4'b1111;
    #10;

    // --- Tecla 2 ---
    while (matricial_lin != 4'b0111) #0.1;
    matricial_col = 4'b1011;
    #105;
    matricial_col = 4'b1111;
    #10;

    // --- Tecla 3 ---
    while (matricial_lin != 4'b0111) #0.1;
    matricial_col = 4'b1101;
    #105;
    matricial_col = 4'b1111;
    #10;

    // --- Tecla 4 ---
    while (matricial_lin != 4'b1011) #0.1;
    matricial_col = 4'b0111;
    #105;
    matricial_col = 4'b1111;
    #10;

    // Última tecla diferente (exemplo: linha = 4'b1110)
    while (matricial_lin != 4'b1110) #0.1;
    matricial_col = 4'b0111;
    #105;
    matricial_col = 4'b1111;
    #10;

    $finish;
  end

endmodule