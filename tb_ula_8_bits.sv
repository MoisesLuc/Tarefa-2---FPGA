module tb_ula_8_bits;
    logic[7:0] b, a;
    logic[3:0] s;
    logic m;
    logic c_in;

    logic[7:0] f;
    logic a_eq_b;
    logic c_out;

    ula_8_bits uut(
        .a(a),
        .b(b),
        .s(s),
        .m(m),
        .c_in(c_in),
        .f(f),
        .a_eq_b(a_eq_b),
        .c_out(c_out)
    );

initial begin
    $dumpfile("ula_8_bits.vcd");
    $dumpvars(0, tb_ula_8_bits);

    // Exibição do cabeçalho da tabela
    $display("M |  S   |    A     |    B     | C_IN |     F    | C_OUT |");
    $display("------------------------------------------------------------------");
    $monitor("%b | %b | %b | %b |  %b   | %b |   %b   |", m, s, a, b, c_in, f, c_out);

    // Laço para testar todas as combinações de m e s, começando com operações aritméticas (m=0)
    for (int i = 0; i < 2; i++) begin
        for (int j = 0; j < 16; j++) begin
            s = j[3:0];
            m = i;
            
            // Combinações de teste
            a = 8'b00000000;
            b = 8'b00000001;
            c_in = 0;
            #10;
            a = 8'b11111111;
            b = 8'b00000001;
            c_in = 0;
            #10;
            a = 8'b01110111;
            b = 8'b10001000;
            c_in = 0;
            #10;
            a = 8'b11100000;
            b = 8'b00001111;
            c_in = 1;
            #10;
            a = 8'b11111111;
            b = 8'b00000000;
            c_in = 1;
            #10;
            a = 8'b01110111;
            b = 8'b00000000;
            c_in = 1;
            #10;
            $display("------------------------------------------------------------------");
        end
    end

$finish; // Finaliza a simulação
end
endmodule