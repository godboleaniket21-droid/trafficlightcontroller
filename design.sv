module traffic_light (input clk,
                     
                      output reg[2:0] light);//3bit output batane ke liye
  
  parameter red= 3'b100,
            green= 3'b010,
            yellow= 3'b001;
  
  parameter s0=0, s1=1,s2=2 ; //three states define kari hai
  
  reg[2:0]state ;
  
  always @(state)
    case(state) //check current state of fsm
      
      s0: light=red;
      s1: light=green;
      s2: light =yellow;
      
      default : light=red;
      
    endcase
  always @(posedge clk)
    case(state)

      s0: begin
        state<= s1;
      end 
      s1: begin
        state <= s2 ;
      end
      s2: begin 
        state <= s0;
      end
      
      default: begin
        state <=s0;
      end
      
    endcase
endmodule

      
      
      
      
      
      
      
      
      
      
      
