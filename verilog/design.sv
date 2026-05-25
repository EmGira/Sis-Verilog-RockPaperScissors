module FSMD(
    input reg clk, reg[1:0]primo, reg[1:0]secondo, reg[0:0]inizio,    //input inizia deve essere un registro, cioè un valore che si salva nel tempo, per poi permettere alla fsm di cambiare stato;
    output reg[1:0]manche, reg[1:0]partita);
    
    

     reg [0:0]inizioFSM = 1'b1;
    //inizializzo tutti i registri, questi registri vengono inizializzati all'inizio (come un initial), poi ad ogni giro di clock manterranno il proprio valore, che hanno ottenuto da DP;
     reg [0:0]stato = 1'b0;                  
     reg [0:0]stato_prossimo = 1'b0;             //registri da 1 bit, non specifico grandezza   //per controllo della FSM
     
     reg [4:0]rmax= 5'b00000;
     reg [4:0]round = 5'b00000;
     reg [4:0]vittorieP1 = 5'b00000;        //per controllo "vincitore partita"
     reg [4:0]vittorieP2 = 5'b00000;
    
     reg [1:0]vincitore = 2'b00;            //per controllo "mossa vincente uguale a quella precedente"
     reg [1:0]mossa = 2'b00;
     reg [3:0]primosecondo = 4'b0000;
     reg[1:0]outMux1 = 2'b00;
     reg[1:0]outMux2 = 2'b00;
    
  

    //aggiorno i registri che devono aggiornarsi a ogni giro di clock,
    always @(posedge clk) begin : UPDATE
    stato = stato_prossimo;     
    inizioFSM = inizio;
    
    end


    //DATAPATH
   always @(posedge clk) begin
        
        if((stato_prossimo == 1'b0 | inizio == 1'b1)) begin  //se inizio = 1, rmax = rmax + primosecondo;  
           
            primosecondo = {primo,secondo};  //concateno primo e secondo, 
            vincitore = 2'b00; 
            mossa = 2'b00;
            vittorieP1 = 5'b00000;             
            vittorieP2 = 5'b00000;                
            rmax = 5'b00100 + primosecondo;
            round = 5'b00000;
            manche = 2'b00;
            partita = 2'b00;
        end 
        if(stato_prossimo == 1'b1 && inizio != 1) begin  
        //----------=======PARTE DESTRA========-----------
            
             primosecondo = {primo,secondo};
            //controllo mossa, vincitore, solo se round è maggiore o uguale a 1
            if(round >= 5'b00001)begin

                case(vincitore)                         //è il demultiplexer, se vincitore = 00, crea un wire outmux1 = 00, cos' per ogni caso;
                    2'b00:                              //prende la mossa di chi ha vinto la manche precedente;
                    outMux1 = 2'b00;
                    2'b01:
                    outMux1 = primo;
                    2'b10:
                    outMux1 = secondo;
                    2'b11:
                    outMux1 = 2'b00;
                endcase  

                if((outMux1 == mossa) && (outMux1 != 2'b00))begin               //se il giocatore che ha vinto prima, sceglie la stessa mossa di prima, primosecondo = 0000, manche non valida
                    primosecondo = 4'b0000;
                end
            end                                         // se l'if non è soddisfatto, primosecondo mantiene il valore assegnato;

            //MUX, vincitore manche
                                    
            case(primosecondo)
                4'b0000:
                    outMux2 = 2'b00;
                4'b0001:
                    outMux2 = 2'b00;
                4'b0010:
                    outMux2 = 2'b00;
                4'b0011:
                    outMux2 = 2'b00;
                4'b0100:
                    outMux2 = 2'b00;
                4'b0101:
                    outMux2 = 2'b11;
                4'b0110:
                    outMux2 = 2'b10;
                4'b0111:
                    outMux2 = 2'b01;
                4'b1000:
                    outMux2 = 2'b00;
                4'b1001:
                    outMux2 = 2'b01;
                4'b1010:
                    outMux2 = 2'b11;
                4'b1011:
                    outMux2 = 2'b10;
                4'b1100:
                    outMux2 = 2'b00;
                4'b1101:
                    outMux2 = 2'b10;
                4'b1110:
                    outMux2 = 2'b01;
                4'b1111:
                    outMux2 = 2'b11;
            endcase                     //ho ottenuto i bit di manche

            manche = outMux2;  //assegno a manche il valore



            //memorizzo nuovo 'vincitore'
            if((outMux2 == 2'b01) || (outMux2 == 2'b10))begin
                vincitore = outMux2;    
            end else begin                                     
                vincitore = 2'b00;                             
            end

            //memorizzo nuovo 'mossa'   potrei usare un case, è uguale
            if(outMux2 == 2'b01)begin
                mossa = primo;
            end
            else if(outMux2 == 2'b10)begin
                mossa = secondo;
            end
            else if((outMux2 == 2'b00) || (outMux2 == 2'b11))begin
                mossa = 2'b00;
            end

            if(outMux2 == 2'b00)begin
                partita = outMux2;         //se il valore manche è 00, la partita sarà 00 (continua)
            end 
            else begin                  //qui c'è un punto di rottura, tutto il resto del DP sarà compreso dentro questo else, perchè se l'out partita è 00 il DP ha finito non deve fare il resto dei calcoli.
                    round = round + 5'b00001;
                    if(outMux2 == 2'b01)begin          //incremento reg round, e vittorieP
                        vittorieP1 = vittorieP1 + 5'b00001;                      
                    end
                    else if(outMux2 == 2'b10)begin
                        vittorieP2 = vittorieP2 + 5'b00001;
                    end

                    if(round >= 5'b00100)begin  
                        if(vittorieP1 >= vittorieP2 + 5'b00010)begin
                            partita = 2'b01;
                        end 
                        else if(vittorieP2 >= vittorieP1 + 5'b00010)begin
                                partita = 2'b10;
                        end
                        else begin
                                partita = 2'b00;
                        end
                    end else begin
                        partita = 2'b00;
                    end

                    if(round == rmax)begin      //se round è uguale a rmax, controllo il giocatore con più punti
                        if(vittorieP1 == vittorieP2)begin
                            partita = 2'b11;  //(pareggio)
                        end
                        if(vittorieP1 > vittorieP2)begin
                            partita = 2'b01;  //(vince P1)
                        end
                        if(vittorieP1 < vittorieP2)begin
                            partita = 2'b10;  //(vince P2)
                        end
                        
                    end
                end//else se manche != 00;
        end //end se inizio 1

        //----------=======FINE=========-----------
       
    end//modulo DATAPATH

    
    //FSM, riceve partita, inizio, restituisce inizio
    always@(stato, partita, inizioFSM)
    begin
        case(stato)
        1'b0:
            if((partita==2'b00 || partita==2'b01 || partita==2'b10 || partita==2'b11) && (inizioFSM==1'b0 || inizioFSM == 1'b1)) begin                   
                inizioFSM = 1'b1;
                stato_prossimo= 1'b1;      //va nel DP con valore inizioFSM = 1
            end 
        1'b1: 
            if(partita==2'b00 && inizioFSM==1'b0) begin            
                inizioFSM=1'b0;
                stato_prossimo= 1'b1;     //rimane in DP con valore inizioFSM = 0;
            end
            else if((partita==2'b01 || partita==2'b10 || partita==2'b11) && inizioFSM==1'b0)begin 
                inizioFSM= 1'b1;
                stato_prossimo= 1'b0;  //fine torna a start
            end
            else if((partita==2'b01 || partita==2'b10 || partita==2'b11) && (inizioFSM==1'b1))begin                 
                inizioFSM= 1'b1;
                stato_prossimo= 1'b0;   //fine torna a start
            end
              else if((partita==2'b00) && (inizioFSM==1'b1))begin                
                inizioFSM= 1'b1;
                stato_prossimo= 1'b1;   //fine torna a start
            end
        endcase
    end
            
            




endmodule