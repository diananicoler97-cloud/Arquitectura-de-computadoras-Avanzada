module contador(
    input  logic clk,        // clock
    input  logic reset,      // reset asincrónico
    output logic [6:0] seg_unidades, // display unidades
    output logic [6:0] seg_decenas   // display decenas
);

    // --------------------------
    // Divisor de frecuencia
    // --------------------------
    logic [23:0] div;   // cambia el tamaño según qué tan lento quieras
    logic enable;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            div <= 0;
            enable <= 0;
        end else begin
            div <= div + 1;
            if (div == 24'd10_000_000) begin // ajustar valor para sim o FPGA
                div <= 0;
                enable <= 1;
            end else begin
                enable <= 0;
            end
        end
    end

    // -------------------------
    // Contador decimal
    // --------------------------
    logic [3:0] unidades, decenas;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            unidades <= 0;
            decenas <= 0;
        end else if (enable) begin
            if (unidades == 9) begin
                unidades <= 0;
                if (decenas == 9)
                    decenas <= 0;
                else
                    decenas <= decenas + 1;
            end else begin
                unidades <= unidades + 1;
            end
        end
    end

    // --------------------------
    // Decodificadores 7 segmentos
    // --------------------------
    function logic [6:0] seg_decode(input logic [3:0] num);
        case(num)
            4'd0: seg_decode = 7'b1000000;
            4'd1: seg_decode = 7'b1111001;
            4'd2: seg_decode = 7'b0100100;
            4'd3: seg_decode = 7'b0110000;
            4'd4: seg_decode = 7'b0011001;
            4'd5: seg_decode = 7'b0010010;
            4'd6: seg_decode = 7'b0000010;
            4'd7: seg_decode = 7'b1111000;
            4'd8: seg_decode = 7'b0000000;
            4'd9: seg_decode = 7'b0010000;
            default: seg_decode = 7'b1111111; // apagado
        endcase
    endfunction

    assign seg_unidades = seg_decode(unidades);
    assign seg_decenas  = seg_decode(decenas);

endmodule
