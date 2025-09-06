module tb_ula_74181;
    logic[3:0] b, a;
    logic[3:0] s;
    logic m;
    logic c_in;

    logic[3:0] f;
    logic a_eq_b;
    logic c_out;

    ula_74181 uut(
        .b(b),
        .a(a),
        .s(s),
        .m(m),
        .c_in(c_in),
        .f(f),
        .a_eq_b(a_eq_b),
        .c_out(c_out)
    );

initial begin
    $dumpfile("ula_74181.vcd");
    $dumpvars(0, tb_ula_74181);

    // Exibição do cabeçalho da tabela
    $display("M |  S   |  A   |  B   | C_IN |  F   | C_OUT |");
    $display("------------------------------------------------------------------");
    $monitor("%b | %b | %b | %b |  %b   | %b |   %b   |", m, s, a, b, c_in, f, c_out);

    // Laço para testar todas as combinações de m e s, começando com operações aritméticas (m=0)
    for (int i = 0; i < 2; i++) begin
        for (int j = 0; j < 16; j++) begin
            s = j[3:0];
            m = i;
            
            // Combinações de teste
            a = 4'b0000;
            b = 4'b0001;
            c_in = 0;
            #10;
            a = 4'b1111;
            b = 4'b0001;
            c_in = 0;
            #10;
            a = 4'b0111;
            b = 4'b1000;
            c_in = 0;
            #10;
            a = 4'b0000;
            b = 4'b0000;
            c_in = 0;
            #10;
            a = 4'b1111;
            b = 4'b0000;
            c_in = 1;
            #10;
            a = 4'b0111;
            b = 4'b0000;
            c_in = 1;
            #10;
            $display("------------------------------------------------------------------");
        end
    end

$finish;
end
endmodule