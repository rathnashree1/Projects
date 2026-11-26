`timescale 1ns/1ps
//`include "define_lib.svh"


interface decode_intf(  input logic                    risc_clk
                        );


         logic [31:0] instruction;
         logic [6:0]  opcode;
         logic [2:0]  func3;
         logic [6:0]  func7;
         logic [31:0] imm;
         logic [4:0]  rs1;
         logic [4:0]  rs2;
         logic [4:0]  rd;
         logic        valid;
 endinterface         

