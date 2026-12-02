module CLA_Adder (
    input clk, c0,               // Clock and initial carry
    input [3:0] a, b,            // Input operands
    output reg [3:0] s,          // Sum output
    output reg Cout              // Final carry-out
);

    reg [3:0] a_reg, b_reg;      // Registers for input operands
    reg c0_reg;                  // Register for initial carry
    wire [3:0] g, p;             // Generate and propagate signals
    wire t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15, t16, t17, t18, t19, t20;

    // Input Registration
    always @(posedge clk) begin
        a_reg <= a;
        b_reg <= b;
        c0_reg <= c0;
    end

    // Generate (g) and Propagate (p) signals using AND and XOR gates
    and (g[0], a_reg[0], b_reg[0]);
    xor (p[0], a_reg[0], b_reg[0]);
    and (g[1], a_reg[1], b_reg[1]);
    xor (p[1], a_reg[1], b_reg[1]);
    and (g[2], a_reg[2], b_reg[2]);
    xor (p[2], a_reg[2], b_reg[2]);
    and (g[3], a_reg[3], b_reg[3]);
    xor (p[3], a_reg[3], b_reg[3]);

    // Intermediate carry terms using AND gates
    and (t1, p[0], p[1]);
    and (t2, g[0], p[1]);
    and (t4, p[0], p[1], p[2]);
    and (t5, g[0], p[1], p[2]);
    and (t6, g[1], p[2]);
    and (t8, p[0], p[1], p[2], p[3]);
    and (t9, g[0], p[1], p[2], p[3]);
    and (t10, g[1], p[2], p[3]);
    and (t11, g[2], p[3]);

    // Final carry terms using OR gates
    or (t3, t2, g[1]);
    or (t7, t5, t6, g[2]);
    or (t12, t9, t10, t11, g[3]);

    // Compute carry for each bit using AND/OR logic
    or (t13, g[0], c0_reg & p[0]);
    or (t14, t3, c0_reg & t1);
    or (t15, t7, c0_reg & t4);
    or (t16, t12, c0_reg & t8); // Final carry-out

    // Compute sum for each bit using XOR gates
    xor (t17, p[0], c0_reg);
    xor (t18, t13, p[1]);
    xor (t19, t14, p[2]);
    xor (t20, t15, p[3]);

    // Output Registration
    always @(posedge clk) begin
        s[0] <= t17;
        s[1] <= t18;
        s[2] <= t19;
        s[3] <= t20;
        Cout <= t16;
    end

endmodule