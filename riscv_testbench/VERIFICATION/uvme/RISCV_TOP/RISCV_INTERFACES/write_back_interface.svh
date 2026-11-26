//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 Vivartan Technologies., All rights reserved////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by Vivartan Technologies is copyrighted by the Association and ownership// 
//of all right, title and interest in and to the works remains with Vivartan Technologies. No works or documents//
//published under Zilla_Gen_0 by Vivartan Technologies may be reproduced,transmitted or copied without the expre//
//-ss written permission of Vivartan Technologies will be considered as a violations of Copyright Act and it may//
//lead to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name : write_back_interface.sv

* Purpose :

* Creation Date : 04-07-2023

* Last Modified : Tue 04 Jul 2023 04:07:19 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/


interface write_back_interface(input logic  risc_clk);

logic[31:0] out;

 logic [1:0]  forward_a ;
 logic [1:0]  forward_b ;

 logic [31:0] alu_out;



endinterface




