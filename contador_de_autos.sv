module contador_autos (
    input  logic clk,
    input  logic rst,
    input  logic S1, S2,         // sensores
    output logic [6:0] seg,      // segmentos
    output logic [3:0] an        // ánodos
);

    // ------------------------------
    // Estado de la FSM
    // ------------------------------
    typedef enum logic [2:0] {
        IDLE,
        S1_ACT,
        S2_ACT,
        ENTER_CONF,
        EXIT_CONF
    } state_t;

    state_t state, next_state;

    // ------------------------------
    // Contador de autos
    // ------------------------------
    logic [6:0] count;  // hasta 99

    // ------------------------------
    // FSM secuencial
    // ------------------------------
    always_ff @(posedge clk or posedge rst) begin
        if (rst) 
            state <= IDLE;
        else 
            state <= next_state;
    end

    // ------------------------------
    // FSM combinacional
    // ------------------------------
    always_comb begin
        next_state = state;
        case (state)
            IDLE: begin
                if (S1 && !S2) next_state = S1_ACT;
                else if (S2 && !S1) next_state = S2_ACT;
            end
            S1_ACT: begin
                if (S2) next_state = ENTER_CONF;
                else if (!S1) next_state = IDLE; // se fue sin entrar
            end
            S2_ACT: begin
                if (S1) next_state = EXIT_CONF;
                else if (!S2) next_state = IDLE; // se fue sin salir
            end
            ENTER_CONF: begin
                if (!S1 && !S2) next_state = IDLE;
            end
            EXIT_CONF: begin
                if (!S1 && !S2) next_state = IDLE;
            end
        endcase
    end

    // ------------------------------
    // Actualización del contador
    // ------------------------------
    always_ff @(posedge clk or posedge rst) begin
        if (rst) 
            count <= 0;
        else begin
            case (state)
                ENTER_CONF: if (count < 99) count <= count + 1;
                EXIT_CONF:  if (count > 0)  count <= count - 1;
            endcase
        end
    end

    // ------------------------------
    // Lógica de display 7 segmentos
    // ------------------------------
    logic [3:0] digit;
    logic [3:0] tens, units;
    logic [16:0] refresh_counter;

    // divisor de reloj (para multiplexar los displays a unos kHz)
    always_ff @(posedge clk) refresh_counter <= refresh_counter + 1;

    // separar decenas y unidades
    assign tens  = count / 10;
    assign units = count % 10;

    // multiplexar
    always_comb begin
        case(refresh_counter[16:15])  // dos displays
            2'b00: begin an = 4'b1110; digit = units; end
            2'b01: begin an = 4'b1101; digit = tens;  end
            default: begin an = 4'b1111; digit = 4'd0; end
        endcase
    end

    // decodificación dígito → 7 segmentos
    always_comb begin
        case (digit)
            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;
            default: seg = 7'b1111111;
        endcase
    end

endmodule
