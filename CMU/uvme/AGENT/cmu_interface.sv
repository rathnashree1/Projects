`timescale 1ns/1ps

interface cmu_interface(input logic               source_clock_in1 ,  
                        input logic               source_clock_in2 ,
                        input logic               source_clock_in3 ,
                        input logic               source_clock_in4 ,
                        input logic               source_clock_in5 ,
                        input logic               source_clock_in6 ,
                        input logic               source_clock_in7 ,
                        input logic               source_clock_in8 ,
                        input logic               source_clock_in9 ,
                        input logic               source_clock_in10,
                        input logic               source_clock_in11,
                        input logic               source_clock_in12,
                        input logic               source_clock_in13,
                        input logic               source_clock_in14,
                        input logic               source_clock_in15,
                        input logic               source_clock_in16);


parameter WIDTH = 32;

  //INPUTS////////////////////////////  

  logic               write_enable           ; 
  logic   [WIDTH-1:0] write_address          ; 
  logic   [WIDTH-1:0] write_data             ; 
  logic   [WIDTH-1:0] secure_clock_enable    ; 
  logic               global_reset           ; 
  logic               source_clock_config    ; 
  logic               source_clock_secure    ; 
        

  //OUTPUTS////////////////////////


  logic              clock_domain_output1   ; 
  logic              clock_domain_output2   ; 
  logic              clock_domain_output3   ; 
  logic              clock_domain_output4   ; 
  logic              clock_domain_output5   ; 
  logic              clock_domain_output6   ; 
  logic              clock_domain_output7   ; 
  logic              clock_domain_output8   ; 
  logic              clock_domain_output9   ; 
  logic              clock_domain_output10  ; 
  logic              clock_domain_output11  ; 
  logic              clock_domain_output12  ; 
  logic              clock_domain_output13  ; 
  logic              clock_domain_output14  ; 
  logic              clock_domain_output15  ; 
  logic              clock_domain_output16  ; 

  logic  [WIDTH-1:0] source_clock_status_register ; 
  logic  [WIDTH-1:0] clk_active_status_register   ; 
  logic  [WIDTH-1:0] clk_inactive_status_register ; 
  logic  [WIDTH-1:0] clk_domain_cmd_status_register ;
  logic  [WIDTH-1:0] clk_powersave_status_register ;


  endinterface
