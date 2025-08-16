`timescale 1ns/1ps

module tb_contador_autos;

    // -------------------------
    // Señales de prueba
    // -------------------------
    logic clk;
    logic rst;
    logic S1, S2;
    logic [6:0] seg;
    logic [3:0] an;

    // -------------------------
    // Instancia del DUT
    // -------------------------
    contador_autos dut (
        .clk(clk),
        .rst(rst),
        .S1(S1),
        .S2(S2),
        .seg(seg),
        .an(an)
    );

    // -------------------------
    // Generador de clock
    // -------------------------
    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz → periodo 10ns

    // -------------------------
    // Estímulos
    // -------------------------
    initial begin
        // Inicialización
        rst = 1;
        S1 = 0; S2 = 0;
        #20;
        rst = 0;

        // Espera un poco
        #50;

        // -----------------
        // Caso 1: Un auto entra (S1 → S2)
        // -----------------
        $display("[%0t] Auto entra", $time);
        S1 = 1; #20;
        S2 = 1; #20;
        S1 = 0; S2 = 0; #40;

        // -----------------
        // Caso 2: Otro auto entra
        // -----------------
        $display("[%0t] Auto entra", $time);
        S1 = 1; #20;
        S2 = 1; #20;
        S1 = 0; S2 = 0; #40;

        // -----------------
        // Caso 3: Un auto sale (S2 → S1)
        // -----------------
        $display("[%0t] Auto sale", $time);
        S2 = 1; #20;
        S1 = 1; #20;
        S1 = 0; S2 = 0; #40;

        // -----------------
        // Caso 4: Amaga entrar (solo S1 se activa y se apaga)
        // -----------------
        $display("[%0t] Amaga entrar (no cambia)", $time);
        S1 = 1; #30;
        S1 = 0; #30;

        // -----------------
        // Caso 5: Amaga salir (solo S2 se activa y se apaga)
        // -----------------
        $display("[%0t] Amaga salir (no cambia)", $time);
        S2 = 1; #30;
        S2 = 0; #30;

        // -----------------
        // Reset
        // -----------------
        $display("[%0t] Reset contador", $time);
        rst = 1; #20;
        rst = 0;

        // Fin de simulación
        #100;
        $stop;
    end

endmodule
