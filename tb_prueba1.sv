`timescale 1ns/1ps

module tb_prueba1();
    logic a, b;
    logic y;

    // Instanciamos el módulo a probar
    prueba1 dut(.a(a), .b(b), .y(y));

    initial begin
        // Generar archivo de ondas para GTKWave
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_prueba1);

        // Secuencia de pruebas
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end
endmodule
