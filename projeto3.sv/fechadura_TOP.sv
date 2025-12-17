//------------------------------------------------------------------------------------------------------------------------
//--------------------------------------MÓDULO FECHADURA TOP--------------------------------------------------------------
//------------------------------------------------------------------------------------------------------------------------


module FechaduraTop (
input 	logic clk, rst, sensor_de_contato, botao_interno, 		botao_bloqueio, botao_config,
input	logic [3:0] matricial_col,
output	logic [3:0] matricial_lin,
output 	logic [6:0] dispHex0, dispHex1, dispHex2, dispHex3, 	dispHex4, dispHex5,
output logic tranca, bip );

logic RESET, ENABLE_T, ENABLE_O, ENABLE_S, DIGITOS_VALID, SETUP_ON, DATA_SETUP_OK;

senhaPac_t DIGITOS_VALUE;
setupPac_t DATA_SETUP_NEW;
bcdPac_t BCD_PAC_O, BCD_PAC_S;

operacional opera(
 .clk(clk),
 .rst(RESET),
 .sensor_contato(sensor_de_contato),
 .botao_interno(botao_interno),
 .botao_bloqueio(botao_bloqueio),
 .botao_config(botao_config),
 .data_setup_new(DATA_SETUP_NEW),
 .data_setup_ok(DATA_SETUP_OK),
 .digitos_value(DIGITOS_VALUE),
 .digitos_valid(DIGITOS_VALID),
 .bcd_pac(BCD_PAC_O),
 .teclado_en(ENABLE_T),
 .display_en(ENABLE_O),
 .setup_on(SETUP_ON),
 .tranca(tranca),
 .bip(bip)
);

setup set(
 .clk(clk),
 .rst(RESET),
 .setup_on(SETUP_ON),
 .digitos_value(DIGITOS_VALUE),
 .digitos_valid(DIGITOS_VALID),
 .display_en(ENABLE_S),
 .bcd_pac(BCD_PAC_S),
 .data_setup_new(DATA_SETUP_NEW),
 .data_setup_ok(DATA_SETUP_OK)
);

resetHold5s reset(
 .clk(clk),
 .reset_in(rst),
 .reset_out(RESET)
);

decodificador_de_teclado teclado(
 .clk(clk),
 .rst(RESET),
 .enable(ENABLE_T),
 .col_matriz(matricial_col),
 .lin_matriz(matricial_lin),
 .digitos_value(DIGITOS_VALUE),
 .digitos_valid(DIGITOS_VALID)
);

display disp(
 .clk(clk),
 .rst(RESET),
 .enable_o(ENABLE_O),
 .enable_s(ENABLE_S),
 .bcd_packet_operacional(BCD_PAC_O),
 .bcd_packet_setup(BCD_PAC_S),
 .HEX0(dispHex0),
 .HEX1(dispHex1),
 .HEX2(dispHex2),
 .HEX3(dispHex3),
 .HEX4(dispHex4),
 .HEX5(dispHex5)
);

endmodule