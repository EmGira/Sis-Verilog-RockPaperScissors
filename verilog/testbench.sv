`timescale 1ns / 1ps

module FSMD_tb();

	integer tbf, outf;
  	  	 reg clk;
  	 reg [1:0] primo, secondo;
  	 reg inizio;
  	 wire [1:0] manche, partita;
     
     
    
    FSMD FSMDsim(
      	clk, primo, secondo, inizio, manche, partita);
    
    always #10 clk = ~clk;
    
    initial begin
      $dumpfile("dump.vcd");
      $dumpvars(1);
      tbf = $fopen("testbench.script", "w");
      outf = $fopen("output_verilog.txt", "w");
      $fdisplay(tbf, "read_blif FSMD.blif");
    
      //0  inizio = 1//   start con rmax a 10
      clk = 1'b0;
      inizio = 1'b1;
      primo = 2'b01;
      secondo = 2'b10;
  	  #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio); 
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);
     
      //1//
      inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b10;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
        $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);
    
      //2//
      inizio = 1'b0;
      primo = 2'b11;
      secondo = 2'b10;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

      //3//
      inizio = 1'b0;
      primo = 2'b11;
      secondo = 2'b10;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //4//
      inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b10;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //5//
      inizio = 1'b0;
      primo = 2'b00;
      secondo = 2'b11;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //6//
      inizio = 1'b0;
      primo = 2'b10;
      secondo = 2'b01;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //7//
      inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b10;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //8//
      inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b11;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //9//
      inizio = 1'b0;
      primo = 2'b10;
      secondo = 2'b11;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

            //10// vince 10, per vantaggio, round = 10, vincite P2 >= vincite P1 + 2;
      inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b10;
      #20
       $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);
            
            //11//   restart con rmax a 4;
      inizio = 1'b0;
      primo = 2'b00;
      secondo = 2'b00;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);
       
               //12//   manche 10,  vitt P2 = 1; 
      inizio = 1'b0;
      primo = 2'b10;
      secondo = 2'b11;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

      
                  //13//      manche 01, vit P1 = 1;
      inizio = 1'b0;
      primo = 2'b10;
      secondo = 2'b01;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);


                  //14//      manche 10, vit P2 = 2, round = 3;
         inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b10;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                        //15//      manche 01, vit P1 = 1, round = 4 = rmax;   //partita 11;
         inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b11;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);


       
                        //16//     restart con rmax a 5;
         inizio = 1'b1;
      primo = 2'b00;
      secondo = 2'b01;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                              //17//     vince 01,  1
         inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b11;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);
                             //18//            // vince 01, 2
         inizio = 1'b0;
      primo = 2'b11;
      secondo = 2'b10;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                              //19//    // vince 01, 3
         inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b11;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                              //20//   // vince 10,   partita = 01, giocano i 4 round minimi, e vince il giocatore che ha più punti;
         inizio = 1'b0;
      primo = 2'b11;
      secondo = 2'b01;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

       
               //21// vince 10, 2            //reset rmax = 4
         inizio = 1'b0;
      primo = 2'b00;
      secondo = 2'b00;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                               //22//     vince 01,  1
         inizio = 1'b0;
      primo = 2'b01;
      secondo = 2'b11;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);
                             //23//            // vince 10, 1
         inizio = 1'b0;
      primo = 2'b11;
      secondo = 2'b01;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                              //24//    // vince 10, 2
         inizio = 1'b0;
      primo = 2'b10;
      secondo = 2'b11;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);

                              //25//   // vince 10,   partita = 10, arrivano a 4, (rmax0), vince chi ha piu punti;
         inizio = 1'b0;
      primo = 2'b11;
      secondo = 2'b01;
  	  #20
        $fdisplay(tbf, "simulate %b %b %b %b %b", primo[1], primo[0],secondo[1], secondo[0], inizio);
       $fdisplay(outf, "Outputs: %b %b %b %b", manche[1], manche[0], partita[1], partita[0]);



      $fclose(tbf);
      $fclose(outf);
      
      $finish;
    end
endmodule


