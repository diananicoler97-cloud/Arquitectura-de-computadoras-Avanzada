module mux{
        input logic [3:0] in,
        input logic [1:0] sel,
        output logic output

};

    always_comb beging
        case(sel)
            2'b00: out =in[0];
            2'b01: out =in[1];
            2'b10: out =in[2];; 
            2'b11: out =in[3];
            defaul: out =1' bx
        endcase
    end
endmodule    

//esto es una cajita con 1 entrada (in)con 4 canales, un selector con dos canales llamado sel
// y una salida con un canal llamado out.
 