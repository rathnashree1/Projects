//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 Vivartan Technologies., All rights reserved/////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by Vivartan Technologies is copyrighted by the Association and ownership// 
//of all right, title and interest in and to the works remains with Vivartan Technologies. No works or documents//
//published under Zilla_Gen_0 by Vivartan Technologies may be reproduced,transmitted or copied without the expre//
//-ss written permission of Vivartan Technologies will be considered as a violations of Copyright Act and it may//
//lead to legal action.                                                                                         //
//                                                                                                              //
//**************************************************************************************************************//                                                                                                              //
//                                                                                                              //
//FILE NAME:                                                                                                    //
//DESCRIPTION:                                                                                                  //   
//AUTHOR:                                                                                                       //               
//DATE:                                                                                                         //
//LAST MODIFIED BY:                                                                                             //
//LAST MODIFIED ON:                                                                                             //
//                                                                                                              //      
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
`include "define_lib.svh"

class mailbox extends uvm_component;

  `uvm_component_utils(mailbox)

  virtual riscv_intf  vif;
  
  agent_dm dm_agent;
  
  logic [31:0] mailbox_1_data;
  logic [31:0] mailbox_2_data;
  logic [31:0] IRQ_de_assert;
  logic [31:0] random_number;
  logic [31:0] clear_flag = 32'h11223344;
  logic [19:0] mailbox_print_addr = 0;
  logic [19:0] mailbox_1_flag_addr;
  logic [19:0] mailbox_2_flag_addr;
  int unsigned fin;

  event phase_reset;

  function new(string name="mailbox",uvm_component parent=null);
     super.new(name,parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
          if (!uvm_config_db#( virtual riscv_intf)::get(this, "*", "riscv_intf", vif))
                `uvm_fatal(get_full_name(),{"Virtual Interface must be set for:",".vif"});
  
   if(!uvm_config_db#(agent_dm)::get(null,"uvm_test_top.env_i","DM_AGENT",dm_agent))
      `uvm_fatal("NO CONFIGURATION",{"configuration instance must be set for: ",get_full_name(),".dm_agent"});

  endfunction : build_phase

//task reset_phase (uvm_phase phase);
  //      ->phase_reset;
//endtask

 task run_phase(uvm_phase phase);  
 //@(phase_reset)
    fork
      mailbox_print();
      mailbox_1();
      mailbox_1_flag_clear();
      mailbox_2();
      mailbox_2_flag_clear();
      end_sim();
    join_none
  endtask

//----------------------`MAILBOX_PRINT----------------------------------------------//

  task mailbox_print();
  begin
    fork
      forever
        begin
          @(vif.dm_cb iff (vif.mem_wr_en && vif.mem_wr_addr  == `MAILBOX_PRINT))
            begin
           mailbox_print_addr = 20'h48009;
           $write("time = %dns  zilla_core - MAILBOX_PRINT : %c",$stime,vif.mem_wr_data);
        end
      end
      forever
        begin
          // $display("EN = %d, Address = %h ", vif.mem_wr_en,vif.mem_wr_addr);
         @(vif.dm_cb iff (vif.mem_wr_en && vif.mem_wr_addr  == mailbox_print_addr))
        begin
          $write("%c",vif.mem_wr_data);
          mailbox_print_addr = mailbox_print_addr +1;
        end
      end
   join_none
end

  endtask

//---------------------------------------`MAILBOX_1 ---------------------------------//
  task mailbox_1();
         forever
       @(vif.dm_cb iff (vif.data_mem_write_en_o && vif.data_mem_write_addr_o == `MAILBOX_1))
        begin
           mailbox_1_data  = vif.data_mem_write_data_o;
          // RAND_REQ
           if(mailbox_1_data == 'hEEAAEEAA)
          begin
           random_number = $urandom_range(32'h8000_0000,32'hffff_ffff);
           begin 
               repeat(1) @(vif.dm_cb);
	           $display("time = %dns  zilla_core - MAILBOX_1_REQ_RAND = 0x%0h random number = 0x%0h",$stime,mailbox_1_data,random_number); 
                 for(int i = 0; i<4; i++)
                  begin
                 dm_agent.data_mem[`MAILBOX_1+i] = random_number[(i*8)+:8];
                 //$display("MB1=%h",dm_agent.data_mem[`MAILBOX_1+i]);
                 end
             end
             end
             end
   endtask


 // FLAG_CLEAR
  task mailbox_1_flag_clear();
    forever
      @(vif.dm_cb iff (vif.data_mem_write_en_o && vif.data_mem_write_addr_o == `MAILBOX_1_FLAG))
        begin
          mailbox_1_flag_addr =  `MAILBOX_1_FLAG;
          $display("time = %dns  zilla_core - MAILBOX_1_FLAG_SET = 0x%0h",$stime,vif.data_mem_write_data_o);
          repeat(1) @(vif.dm_cb);
          $display("time = %dns  zilla_core - MAILBOX_1_FLAG_CLEAR = 0x%0h",$stime,clear_flag); 
          for(int i = 0; i<4; i++)
           begin
            dm_agent.data_mem[mailbox_1_flag_addr+i] = clear_flag[(i*8)+:8];
       //     $display("CLEAR FLAG[%h] = %h",mailbox_1_flag_addr+i,dm_agent.data_mem[mailbox_1_flag_addr+i]);
           end 
        end
   endtask


//---------------------------------------`MAILBOX_2 ---------------------------------//
  task mailbox_2();
 // $display("time = %dns EN = %d MAILBOX_2=%h",$time,vif.data_mem_write_en_o,vif.data_mem_write_addr_o);

      forever 
        @(vif.dm_cb iff (vif.data_mem_write_en_o && vif.data_mem_write_addr_o == `MAILBOX_2))
        begin
          mailbox_2_data  = vif.data_mem_write_data_o;
          // RAND_REQ
           if(mailbox_2_data == 'hEEAAEEAA) begin
           random_number = $urandom_range(32'h8000_0000,32'hffff_ffff);
           begin 
               repeat(1) @(vif.dm_cb);
	           $display("time = %dns  zilla_core - MAILBOX_2_REQ_RAND = 0x%0h random number = 0x%0h",$stime,mailbox_2_data,random_number); 
               for(int i = 0; i<4; i++)
               begin
                 dm_agent.data_mem[`MAILBOX_2+i] = random_number[(i*8)+:8]; 
               end  
             end
             end
           end
   endtask


 // FLAG_CLEAR
  task mailbox_2_flag_clear();
    forever
      @(vif.dm_cb iff(vif.data_mem_write_en_o && vif.data_mem_write_addr_o == `MAILBOX_2_FLAG))
        begin
          mailbox_2_flag_addr =  `MAILBOX_2_FLAG;
          $display("time = %dns  zilla_core - MAILBOX_2_FLAG_SET = 0x%0h",$stime,vif.data_mem_write_data_o);
          repeat(1) @(vif.dm_cb);
          $display("time = %dns  zilla_core - MAILBOX_2_FLAG_CLEAR = 0x%0h",$stime,clear_flag); 
          for(int i = 0; i<4; i++)
           begin
            dm_agent.data_mem[mailbox_2_flag_addr+i] = clear_flag[(i*8)+:8];
           end 
        end
   endtask
    
  // --------------------END_SIM -------------------------
  task end_sim();
    logic exit = 0;
    fork
       forever
       @(vif.dm_cb iff (vif.data_mem_write_en_o && vif.data_mem_write_addr_o == `MAILBOX_1))
       begin
       mailbox_1_data  = vif.data_mem_write_data_o;
       if(mailbox_1_data == 'hEEAAAAEE)
             begin
              exit =  1'b1;
              $display("time = %dns  zilla_core - MAILBOX_1_END_SIM = 0x%0h",$stime,mailbox_1_data);
              end

       end
     forever
       @(vif.dm_cb iff (vif.data_mem_write_en_o && vif.data_mem_write_addr_o == `MAILBOX_2 && exit == 1'b1))
       begin
         mailbox_2_data  = vif.data_mem_write_data_o;
         exit = 1'b0;
         $display("time = %dns  zilla_core - MAILBOX_2_ERROR_COUNT = %0d",$stime,mailbox_2_data);
         result_check();
      end 

    join_none
   endtask



task result_check();
      logic [31:0] data_q[$];
      int unsigned k = 0;
	int fin;
       fin=$fopen("mem_dump.txt","w");
       //for(int i = 0; i<65468; i++)
       for(int i = 0; i<1300; i++)
       begin
         for(int j = 0;j<4;j++)
                        data_q[i][(8*j) +:8] = dm_agent.data_mem[(20'h48110+k+j)];
          // $display("i =%d k=%d j=%d DATA_MEM = %h ",i,k,j,dm_agent.data_mem[(20'h48110+k+j)]);
           //$display(" DATA_MEM = %h ",dm_agent.data_mem[(20'h48110+k+j)]);
	$fdisplay(fin,"%0d",$signed(data_q[i]));
	//$fdisplay(fin,"%0h",data_q[i]);
    //$display("data[%d]=%h",i,data_q[i]);
	//$fdisplay(fin,"datamem[%0h]=%0h",(20'h48110+k),data_q[i]);
    
           k = k+4;
                 end
	  $fclose(fin);
          $display("\n");
      // for(int i = 0;i<data_q.size;i=i+3)
        //  $display("\tmemory_check - i=%d OPERAND1 = 0x%0d OPERAND2 = 0x%0d RESULT = 0x%0d",i,data_q[i],data_q[i+1],data_q[i+2]);
   endtask

//PC mointor//
/*
   task mailbox_pc(); // task to get pc value
      forever 
        @(vif.dm_cb )
        begin
         	 if(vif.PC)
              begin
               for(int i = 0; i<20; i++)
                begin
               dm_agent.data_mem[`MAILBOX_1+i] = vif.PC;
               end 
            end
        end
 endtask
*/
endclass

 
