`timescale 1ns/1ps

module tb_my_acc;

    // Parametri
    localparam N = 15;
    reg [14:0] B;
    reg CLK;
    reg CE;
    reg SCLR;
    wire [14:0] Q;
    wire [14:0] Q2;

    // Istanza del DUT
    my_acc #(
    .N (N)
    )
    dut 
    (
        .B(B),
        .CLK(CLK),
        .CE(CE),
        .SCLR(SCLR),
        .Q(Q2)
    );

    // Clock generator: 10ns period (100 MHz)
    initial begin
        CLK = 0;
        forever #5 CLK = ~CLK;
    end

    // Stimuli
    initial begin
        // inizializzazione
        B = 0;
        CE = 0;
        SCLR = 0;

        // reset iniziale
        SCLR = 1;
        #20;
        SCLR = 0;

        // test somma con CE=1
        CE = 1;
        B = 15;   #10;
        B = 5;    #10;
        B = 3;    #10;

        // disabilita CE
        CE = 0;
        B = 10;   #10;

        // riabilita CE
        CE = 1;
        B = 7;    #10;

        // reset sincrono durante funzionamento
        SCLR = 1; #10;
        SCLR = 0;

        // ulteriori somme
        B = 2;    #10;
        B = 4;    #10;

        // termina simulazione
        #20;
        $finish;
    end

    // Monitoraggio
    initial begin
        $display("Time\tCE\tSCLR\tB\tQ");
        $monitor("%0t\t%b\t%b\t%0d\t%0d", $time, CE, SCLR, B, Q);
    end


c_accum_0 your_instance_name (

  .B(B),            // input wire [14 : 0] B
  .CLK(CLK),        // input wire CLK
  .CE(CE),          // input wire CE
  .SCLR(SCLR),      // input wire SCLR
  .Q(Q)            // output wire [14 : 0] Q
);

endmodule
