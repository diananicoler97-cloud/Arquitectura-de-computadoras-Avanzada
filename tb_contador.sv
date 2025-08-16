`timescale 1ns/1ps

module tb_contador();

    logic clk, reset;
    logic [6:0] seg_u, seg_d;

    // Instanciamos el contador
    contador dut(
        .clk(clk),
        .reset(reset),
        .seg_unidades(seg_u),
        .seg_decenas(seg_d)
    );

    // Generamos clock (10ns período = 100 MHz)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("contador.vcd");
        $dumpvars(0, tb_contador);

        // Inicialización
        clk = 0;
        reset = 1;
        #20 reset = 0;

        // Simular por un tiempo
        #200000 $finish; 
    end

endmodule
