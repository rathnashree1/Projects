//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 Vivartan Technologies.; All rights reserved////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by Vivartan Technologies is copyrighted by the Association and ownership// 
//of all right; title and interest in and to the works remains with Vivartan Technologies. No works or documents//
//published under Zilla_Gen_0 by Vivartan Technologies may be reproduced;transmitted or copied without the expre//
//-ss written permission of Vivartan Technologies will be considered as a violations of Copyright Act and it may//
//lead to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name ; interface_tb.sv

* Purpose ; interface for Packet processor External memory 

* Creation Date ; 20-11-2023

* Last Modified ; Tue 18 Apr 2023 10;45:07 PM IST

* Created By ; Rathnasree   

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

// interface declaration //
interface pkt_proc_ext_mem_interface_tb(input logic wr_rd_clock);

                 logic                        pp_resetn                      ;
                 logic                        enq_req_i                      ;
                 logic   [`DATA_WIDTH-1:0]    wr_data_i                      ;
                 logic                        in_sop_i                       ;     
                 logic                        in_eop_i                       ;   
                 logic                        deq_req_i                      ;   
                 logic       [4:0]            packet_len                     ; 
                 logic       [1:0]            pp_type                        ;
                 logic       [1:0]            pp_prior                       ;  
                 logic                        pp_empty                       ;
                 logic                        packet_drop                    ;
                 logic   [`DATA_WIDTH-1:0]    pp_rd_data                     ;
                 logic                        pp_out_sop                     ;
                 logic                        pp_out_eop                     ;                      
                 logic                        pp_full                        ;
                 logic                        pp_overflow                    ;
                 logic                        pp_underflow                   ;
                 logic                        pp_afull                       ;
                 logic                        pp_aempty                      ;
               //    clocking cb @ (posedge mem_clk);
//    default input #0 output #0;
//       input    axi_rd_en               ; 
//    endclocking

endinterface






