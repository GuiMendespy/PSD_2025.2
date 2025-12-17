//--------------------------------------------------------------------------------------------------
//---------------------------------TESTES SETUP-----------------------------------------------------
//--------------------------------------------------------------------------------------------------

`timescale 1ns/1ps

module testeBranch_setup();
  // Entradas
  logic clk;
  logic rst;
  logic setup_on;
  senhaPac_t  digitos_value;
  logic digitos_valid;

  // Saídas
  bcdPac_t bcd_pac;
  setupPac_t data_setup_new;
  logic display_en, data_setup_ok;

  // DUT
  setup dut(
    .clk(clk),
    .rst(rst),
    .setup_on(setup_on),
    .digitos_value(digitos_value),
    .digitos_valid(digitos_valid),
    .bcd_pac(bcd_pac),
    .data_setup_new(data_setup_new),
    .display_en(display_en),
    .data_setup_ok(data_setup_ok)
  );
  
  always #0.5 clk = ~clk;
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0);
    
    //Inicialização dos Inputs
    clk = 1;
    rst = 0;
    digitos_valid = 0;
    setup_on = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    
    
    
    // ------------------------------------
    // ---------- TESTE DE RESET ----------
    // ------------------------------------
    $display("-----------------------------------------\n");
    $display("----------COMEÇO TESTE DE RESET----------\n");
    $display("-----------------------------------------\n");
    
    rst = 1;
    #1
    rst = 0;
    
    if(display_en == 0 && bcd_pac == 'hBBBBBB && data_setup_ok == 0)begin
      $display("Reset Concluido com Sucesso!");
    end
    else 
      $display("Reset Fracassado");
               
    $display("---------------------------------------\n");
    $display("----------FIM TESTE DE RESET-----------\n");
    $display("---------------------------------------\n");
    #1
    
    // -----------------------------------------------------------------------
    // ---------- TESTE Setup On -> Entrar definitivamente no Setup ----------
    // -----------------------------------------------------------------------
    $display("-----------------------------------------\n");
    $display("----------COMEÇO TESTE SETUP_ON----------\n");
    $display("-----------------------------------------\n");
    
    setup_on = 1;
    #1
    setup_on = 0;
    
    if(display_en == 1 && bcd_pac == 'h1BBBB1 && data_setup_ok == 0)begin
      $display("Setup_on Concluido com Sucesso!, entrou no estado Ativar_Bip ");
    end
    else 
      $display("Setup_on Fracassado");
    
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF15;
    #1
    if(display_en == 1 && bcd_pac == 'h1BBBB1 && data_setup_ok == 0)begin
      $display("Bip_status Alterado comm Sucesso! ");
    end
    else 
      $display("Bip_status Alterado com Fracasso");
    #1
    
    digitos_value = 80'hFFFFFFFFFFFFFFFFF150;
    #1
    if(display_en == 1 && bcd_pac == 'h1BBBB0 && data_setup_ok == 0)begin
      $display("Bip_status desativado comm Sucesso! ");
    end
    else 
      $display("Bip_status desativado com Fracasso");
    #0.5
    
    $display("---------------------------------------\n");
    $display("----------FIM TESTE Setup_on-----------\n");
    $display("---------------------------------------\n");
    
    // -----------------------------------------------------------------------
    // ---------- TESTE Bip_Ativado -> Entrar definitivamente no Temp_bip ----
    // -----------------------------------------------------------------------
    $display("-----------------------------------------\n");
    $display("----------COMEÇO TESTE TEMP_BIP----------\n");
    $display("-----------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    digitos_valid = 0;
    if(display_en == 1 && bcd_pac == 'h2BBB05 && data_setup_ok == 0)begin
      $display("Estado Temp_bip com Sucesso! ");
    end
    else 
      $display("Estado Temp_bip com Fracasso!");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF0;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF09;
    #1
    if(display_en == 1 && bcd_pac == 'h2BBB09 && data_setup_ok == 0)begin
      $display("Bip_Time Alterado comm Sucesso! ");
    end
    else 
      $display("Bip_Time Alterado com Fracasso");
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF090;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF0908;
    #1
    if(display_en == 1 && bcd_pac == 'h2BBB08 && data_setup_ok == 0)begin
      $display("Bip_status alterado comm Sucesso! ");
    end
    else 
      $display("Bip_status alterado com Fracasso");
    #0.5
    
    $display("---------------------------------------\n");
    $display("----------FIM TESTE TEMP_BIP-----------\n");
    
    // -----------------------------------------------------------------------
    // ---------- TESTE TEMP TANCA AUT TIME-----------------------------------
    // -----------------------------------------------------------------------
    $display("------------------------------------------------\n");
    $display("----------COMEÇO TESTE TRANCA AUT TIME----------\n");
    $display("------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    digitos_valid = 0;
    if(display_en == 1 && bcd_pac == 'h3BBB05 && data_setup_ok == 0)begin
      $display("Estado Temp_Tranca com Sucesso! ");
    end
    else 
      $display("Estado Temp_Tranca com Fracasso!");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF0;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF09;
    #1
    if(display_en == 1 && bcd_pac == 'h3BBB09 && data_setup_ok == 0)begin
      $display("Tranca Alterada comm Sucesso! ");
    end
    else 
      $display("Tranca Alterado com Fracasso");
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF090;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF0908;
    #1
    if(display_en == 1 && bcd_pac == 'h3BBB08 && data_setup_ok == 0)begin
      $display("Tranca alterado comm Sucesso! ");
    end
    else 
      $display("Tranca alterado com Fracasso");
    #0.5
    
    $display("----------------------------------------------\n");
    $display("----------FIM TESTE TRANCA AUT TIME-----------\n");
    
    // -----------------------------------------------------------------------
    // ---------- TESTE SENHA MASTER------------------------------------------
    // -----------------------------------------------------------------------
    $display("------------------------------------------------\n");
    $display("----------COMEÇO TESTE SENHA MASTER-------------\n");
    $display("------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_valid = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    
    if(display_en == 1 && bcd_pac == 'h4BBBBB && data_setup_ok == 0)begin
      $display("Estado Senha Master alcançado com Sucesso! ");
    end
    else 
      $display("Estado Senha Master alcançado com Fracasso");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF1;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF12;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF123;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF1234;
    
	$display("----------------------------------------------\n");
    $display("----------FIM TESTE SENHA MASTER--------------\n");
    #0.5
    
    // -----------------------------------------------------------------------
    // ---------- TESTE SENHA 1-----------------------------------------------
    // -----------------------------------------------------------------------
    $display("------------------------------------------------\n");
    $display("----------COMEÇO SENHA 1------------------------\n");
    $display("------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_valid = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    
    if(display_en == 1 && bcd_pac == 'h5BBBBB && data_setup_ok == 0)begin
      $display("Estado Senha 1 alcançado com Sucesso! ");
    end
    else 
      $display("Estado Senha 1 alcançado com Fracasso");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF8;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF83;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF839;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF8398;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFF83981;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFF839819;
    #1
    digitos_value = 80'hFFFFFFFFFFFFF8398191;
    #1
    digitos_value = 80'hFFFFFFFFFFFF83981915;
    #1
    digitos_value = 80'hFFFFFFFFFFF839819150;
    #1
    digitos_value = 80'hFFFFFFFFFF8398191501;
    #1
    digitos_value = 80'hFFFFFFFFF83981915011;
    
    $display("----------------------------------------------\n");
    $display("----------FIM TESTE SENHA 1--------------\n");
    #0.5
    
    // -----------------------------------------------------------------------
    // ---------- TESTE SENHA 2-----------------------------------------------
    // -----------------------------------------------------------------------
    $display("------------------------------------------------\n");
    $display("----------COMEÇO SENHA 2------------------------\n");
    $display("------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_valid = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    
    if(display_en == 1 && bcd_pac == 'h6BBBBB && data_setup_ok == 0)begin
      $display("Estado Senha 2 alcançado com Sucesso! ");
    end
    else 
      $display("Estado Senha 2 alcançado com Fracasso");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF8;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF83;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF839;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF8399;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFF83991;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFF839914;
    #1
    digitos_value = 80'hFFFFFFFFFFFFF8399147;
    #1
    digitos_value = 80'hFFFFFFFFFFFF83991470;
    #1
    digitos_value = 80'hFFFFFFFFFFF839914709;
    #1
    digitos_value = 80'hFFFFFFFFFF8399147091;
    #1
    digitos_value = 80'hFFFFFFFFF83991470912;
    
    $display("----------------------------------------------\n");
    $display("----------FIM TESTE SENHA 2--------------\n");
    #0.5
    // -----------------------------------------------------------------------
    // ---------- TESTE SENHA 3-----------------------------------------------
    // -----------------------------------------------------------------------
    $display("------------------------------------------------\n");
    $display("----------COMEÇO SENHA 3------------------------\n");
    $display("------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_valid = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    
    if(display_en == 1 && bcd_pac == 'h7BBBBB && data_setup_ok == 0)begin
      $display("Estado Senha 3 alcançado com Sucesso! ");
    end
    else 
      $display("Estado Senha 3 alcançado com Fracasso");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF8;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF83;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF839;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF8399;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFF83991;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFF839914;
    #1
    digitos_value = 80'hFFFFFFFFFFFFF8399147;
    
    $display("----------------------------------------------\n");
    $display("----------FIM TESTE SENHA 3--------------\n");
    #0.5
    // -----------------------------------------------------------------------
    // ---------- TESTE SENHA 4-----------------------------------------------
    // -----------------------------------------------------------------------
    $display("------------------------------------------------\n");
    $display("----------COMEÇO SENHA 4------------------------\n");
    $display("------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_valid = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    
    if(display_en == 1 && bcd_pac == 'h8BBBBB && data_setup_ok == 0)begin
      $display("Estado Senha 4 alcançado com Sucesso! ");
    end
    else 
      $display("Estado Senha 4 alcançado com Fracasso");
    #0.5
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFF8;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFFF83;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFFF839;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFFF8398;
    #1
    digitos_value = 80'hFFFFFFFFFFFFFFF83981;
    
    $display("----------------------------------------------\n");
    $display("----------FIM TESTE SENHA 4--------------\n");
    #0.5
    
    // -----------------------------------------------------------------------
    // ---------- TESTE EXIT SETUP-----------------------------------------------
    // -----------------------------------------------------------------------
    $display("---------------------------------------------------\n");
    $display("----------COMEÇO EXIT SETUP------------------------\n");
    $display("---------------------------------------------------\n");
    
    digitos_valid = 1;
    #1
    digitos_valid = 0;
    digitos_value = 80'hFFFFFFFFFFFFFFFFFFFF;
    if(display_en == 0 && bcd_pac == 'hBBBBBB && data_setup_ok == 1)begin
      $display("Estado Armazenar setup alcançado com Sucesso! ");
    end
    else 
      $display("Estado  Armazenar setup alcançado com Fracasso");
    
    $display("----------------------------------------------\n");
    $display("----------FIM TESTE EXIT SETUP----------------\n");
    $finish;
    
  end
endmodule