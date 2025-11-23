module debouce_teclado(
  input logic clk,
  input logic rst,
  input logic valid_prov,
  output logic tecla_valid);

  logic [15:0] tp = 0;
  logic [3:0] c0 = 0;
  localparam  c1 = 4'b1111;
  enum logic [2:0] {inicial, debounce, decodificar, dispSaida, teclaValid, reset} estado;

  always @(posedge rst or posedge clk) begin

      if (rst) begin
        estado <= reset;
        tp <= 0
        c0 = 4'b0111;
      end else
          case (estado)
            inicial: begin
              case(c0)

                4'01111:begin
                  estado <= db;
                
              if(valid_prov) begin
                estado <= db;
                tp <= 0;
              end
              else if(clk) begin 
                estado <= inicial;
              end
            end
            db : begin
              tp <= tp + 1;
              if(!valid_prov) begin
                estado <= inicial;
              end
              else if(tp >= 100) begin
                estado <= a;
              end
              else estado <= db;
            end
            a : begin
              if(!valid_prov) begin
                estado <= temp;
              end 
            end
            temp: begin
              estado <= inicial;
              tp <= 0;
            end
            default : begin
              tp <= 0;
              estado <= inicial;
            end
         endcase
  end
  always_comb begin
    if(rst) begin
      tecla_valid = 0;
    end
    case (estado)
      inicial: tecla_valid = 0;
      db : tecla_valid = 0;
      a : tecla_valid = 1;
      temp : tecla_valid = 0;
    endcase
  end
endmodule
            
          
            
          
    
