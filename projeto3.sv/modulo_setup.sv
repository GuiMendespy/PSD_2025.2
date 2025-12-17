//------------------------------------------------------------------------------------------------------------------------
//------------------------------------------MÓDULO SETUP------------------------------------------------------------------
//------------------------------------------------------------------------------------------------------------------------


module setup (
  input		logic		    clk,
  input		logic		    rst,
  input		logic		    setup_on,
  input		senhaPac_t	digitos_value,
  input		logic		    digitos_valid,
  output	logic		    display_en,
  output	bcdPac_t	  bcd_pac,
  output	setupPac_t 	data_setup_new,
  output	logic		    data_setup_ok
);
  enum logic [4:0] {
    reset,
    setup_off,
    ativar_bip,
    temp_bip,
    temp_trancamento,
    estado_senha_master,
    senha1,
    senha2,
    senha3,
    senha4,
    armazenar_setup
  } estado;

  logic bip_status, confirmar, exit_setup;
  logic [7:0] bip_time, tranca_aut_time;
  logic [79:0] ent_ant, dig_val, senha_prov;

  assign confirmar = digitos_valid && (digitos_value.digits[0] != 'hE && digitos_value.digits[0] != 'hB);
  //assign exit_setup = (digitos_value.digits[0] == 'hB);
  assign dig_val = digitos_value;

  always_ff @(posedge clk, posedge rst) begin
    if (rst) begin
      estado <= setup_off;
      data_setup_new.bip_status <= 1;
      data_setup_new.bip_time <= 5;
      data_setup_new.tranca_aut_time <= 5;
      data_setup_new.senha_master.digits <= 80'hFFFFFFFFFFFFFFFF1234;
      data_setup_new.senha_1.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
      data_setup_new.senha_2.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
      data_setup_new.senha_3.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
      data_setup_new.senha_4.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
		 bip_time <= 5;
		 tranca_aut_time <= 5;
		 bip_status <= 1;
      ent_ant <= 80'hFFFFFFFFFFFFFFFFFFFF;
      senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
    end
    else begin
      case (estado)
        reset: begin
          data_setup_new.bip_status <= 1;
          data_setup_new.bip_time <= 5;
          data_setup_new.tranca_aut_time <= 5;
			data_setup_new.senha_master.digits <= 80'hFFFFFFFFFFFFFFFF1234;
			data_setup_new.senha_1.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
			data_setup_new.senha_2.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
			data_setup_new.senha_3.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
			data_setup_new.senha_4.digits <= 80'hFFFFFFFFFFFFFFFFFFFF;
          bip_time <= 5;
          tranca_aut_time <= 5;
          bip_status <= 1;
          ent_ant <= 80'hFFFFFFFFFFFFFFFFFFFF;
          senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
          estado <= setup_off;
        end
        setup_off: begin
          if(setup_on) begin
            estado <= ativar_bip;
            ent_ant <= 80'hFFFFFFFFFFFFFFFFFFFF;
            senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
            bip_status <= data_setup_new.bip_status;
          end
        end
        ativar_bip: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if(confirmar) begin
					data_setup_new.bip_status = bip_status;
              bip_time <= ((data_setup_new.bip_time / 10) << 4) | (data_setup_new.bip_time % 10);
              ent_ant <= 80'hFFFFFFFFFFFFFFFFFFFF;
              estado <= temp_bip;
            end
            else if(digitos_value.digits[0] == 'h0) bip_status <= 0;
            else if(digitos_value.digits[0] == 'h1) bip_status <= 1;
        end
        temp_bip: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if (confirmar) begin
              if (((bip_time >> 4) * 10 + (bip_time & 'h0F)) < 5)
                data_setup_new.bip_time <= 5;
              else if ((bip_time >> 4) * 10 + (bip_time & 'h0F) > 60)
                data_setup_new.bip_time <= 60;
              else
                data_setup_new.bip_time <= (bip_time >> 4) * 10 + (bip_time & 'hF);

              estado <= temp_trancamento;
              tranca_aut_time <= (((data_setup_new.tranca_aut_time - (data_setup_new.tranca_aut_time % 10)) / 10) << 4) | (data_setup_new.tranca_aut_time % 10);
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                bip_time = (bip_time << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        temp_trancamento: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if(confirmar) begin
              estado <= estado_senha_master;
              senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;

              if ((tranca_aut_time >> 4) * 10 + (tranca_aut_time & 'hF) < 5)
                data_setup_new.tranca_aut_time <= 5;
              else if ((tranca_aut_time >> 4) * 10 + (tranca_aut_time & 'hF) > 60)
                data_setup_new.tranca_aut_time <= 60;
              else
                data_setup_new.tranca_aut_time <= (tranca_aut_time >> 4) * 10 + (tranca_aut_time & 'hF);
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                tranca_aut_time = (tranca_aut_time << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        estado_senha_master: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if (confirmar) begin
              if (senha_prov[3*4 +:4] != 'hF)
                data_setup_new.senha_master <= senha_prov | 80'hFFFFFFFF000000000000;
              senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
              estado <= senha1;
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                senha_prov = (senha_prov << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        senha1: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if (confirmar) begin
              if (senha_prov[3*4 +:4] != 'hF)
                data_setup_new.senha_1 <= senha_prov | 80'hFFFFFFFF000000000000;
              senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
              estado <= senha2;
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                senha_prov = (senha_prov << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        senha2: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if (confirmar) begin
              if (senha_prov[3*4 +:4] != 'hF)
                data_setup_new.senha_2 <= senha_prov | 80'hFFFFFFFF000000000000;
              senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
              estado <= senha3;
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                senha_prov = (senha_prov << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        senha3: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if (confirmar) begin
              if (senha_prov[3*4 +:4] != 'hF)
                data_setup_new.senha_3 <= senha_prov | 80'hFFFFFFFF000000000000;
              senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
              estado <= senha4;
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                senha_prov = (senha_prov << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        senha4: begin
          	if (digitos_value.digits[0] == 'hB) estado <= armazenar_setup;
            else if (confirmar) begin
              if (senha_prov[3*4 +:4] != 'hF)
                data_setup_new.senha_4 <= senha_prov | 80'hFFFFFFFF000000000000;
              senha_prov <= 80'hFFFFFFFFFFFFFFFFFFFF;
              estado <= armazenar_setup;
            end
            else if (dig_val != ent_ant) begin
              if ((dig_val & 'hF) <= 9)
                senha_prov = (senha_prov << 4) | (dig_val & 'hF);
              ent_ant = dig_val;
            end
        end
        armazenar_setup: begin
          estado <= setup_off;
        end
        default: estado <= reset;
      endcase
    end
  end

  always_comb begin
    if(rst) begin
      display_en = 0;
      bcd_pac = 'hBBBBBB;
      data_setup_ok = 0;
    end
    else begin
		 case(estado)
			setup_off: begin
			  display_en = 0;
			  bcd_pac = 'hBBBBBB;
			  data_setup_ok = 0;
			end
			ativar_bip: begin
			  display_en = 1;
			  bcd_pac.BCD0 = bip_status;
			  bcd_pac.BCD1 = 'hB;
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h1;
			  
			  data_setup_ok = 0;
			end
			temp_bip: begin
			  display_en = 1;
			  
			  bcd_pac.BCD0 = bip_time;
			  bcd_pac.BCD1 = (bip_time >> 4);
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h2;
			  
			  data_setup_ok = 0;
			end
			temp_trancamento: begin
			  display_en = 1;
			  bcd_pac.BCD0 = tranca_aut_time;
			  bcd_pac.BCD1 = (tranca_aut_time >> 4);
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h3;
			  data_setup_ok = 0;
			end
			estado_senha_master: begin
			  display_en = 1;
			  bcd_pac.BCD0 = 'hB;
			  bcd_pac.BCD1 = 'hB;
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h4;
			  data_setup_ok = 0;
			end
			senha1: begin
			  display_en = 1;
			  bcd_pac.BCD0 = 'hB;
			  bcd_pac.BCD1 = 'hB;
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h5;
			  data_setup_ok = 0;
			end
			senha2: begin
			  display_en = 1;
			  bcd_pac.BCD0 = 'hB;
			  bcd_pac.BCD1 = 'hB;
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h6;
			  data_setup_ok = 0;
			end
			senha3: begin
			  display_en = 1;
			  bcd_pac.BCD0 = 'hB;
			  bcd_pac.BCD1 = 'hB;
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h7;
			  data_setup_ok = 0;
			end
			senha4: begin
			  display_en = 1;
			  bcd_pac.BCD0 = 'hB;
			  bcd_pac.BCD1 = 'hB;
			  bcd_pac.BCD2 = 'hB;
			  bcd_pac.BCD3 = 'hB;
			  bcd_pac.BCD4 = 'hB;
			  bcd_pac.BCD5 = 'h8;
			  data_setup_ok = 0;
			end
			armazenar_setup: begin // mantive estado anterior de senha 4, para não haver inconsistência no teclado enquanto estiver no estado armazenar_setup
			  display_en = 0;
			  bcd_pac = 'hBBBBBB;
			  data_setup_ok = 1;
			end
			default: begin
			display_en = 0;
			bcd_pac = 'hBBBBBB;
			data_setup_ok = 0;
			end
		 endcase
	 end
  end
endmodule