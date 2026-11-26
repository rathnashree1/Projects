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
class mailbox_env extends uvm_env;

  `uvm_component_utils(mailbox_env)

   //mailbox m_agent;

    print_mailbox p_mbx;
    mailbox_test  mailbox_test_mbx;
    hello h_test_mbx;
    sumation sum_mbx;
    addition add_mbx;
    subtraction sub_mbx;
    multiplication mul_mbx;
    jal_jalr j_mbx; 
    ntask t_mbx;
    sha sha_mbx;

    int8 int8_mbx;
    int16 int16_mbx;
    int32 int32_mbx;
    uint8 uint8_mbx;
    uint16 uint16_mbx;
    uint32 uint32_mbx;
    add    addition_mbx;

function new(string name="mailbox_env",uvm_component parent=null);
  super.new(name,parent);
  // m_agent = mailbox::type_id::create("m_agent",this);
endfunction

function void build_phase(uvm_phase phase);
  super.build_phase(phase);	
  if($test$plusargs("print_mailbox"))
    p_mbx = print_mailbox::type_id::create("p_mbx",this);
  if($test$plusargs("mailbox_test"))
    mailbox_test_mbx = mailbox_test::type_id::create("mailbox_test_mbx",this);
 if($test$plusargs("hello"))
    h_test_mbx = hello::type_id::create("h_test_mbx",this);
 if($test$plusargs("sumation"))
    sum_mbx = sumation::type_id::create("sum_mbx",this);
if($test$plusargs("addition"))
    add_mbx = addition::type_id::create("add_mbx",this);
if($test$plusargs("jal_jalr"))
    j_mbx = jal_jalr::type_id::create("j_mbx",this);
if($test$plusargs("ntask"))
    t_mbx = ntask::type_id::create("t_mbx",this);
    if($test$plusargs("subtraction"))
    sub_mbx = subtraction::type_id::create("sub_mbx",this);
 if($test$plusargs("multiplication"))
    mul_mbx = multiplication::type_id::create("mul_mbx",this);



 if($test$plusargs("int8"))
    int8_mbx = int8::type_id::create("int8_mbx",this);
 if($test$plusargs("int16"))
   int16_mbx = int16::type_id::create("int16_mbx",this);
 if($test$plusargs("int32"))
   int32_mbx = int32::type_id::create("int32_mbx",this);

 if($test$plusargs("uint8"))
   uint8_mbx = uint8::type_id::create("uint8_mbx",this);
 if($test$plusargs("uint16"))
   uint16_mbx = uint16::type_id::create("uint16_mbx",this);
  if($test$plusargs("uint32"))
   uint32_mbx = uint32::type_id::create("uint32_mbx",this);
   if($test$plusargs("add"))
   addition_mbx = add::type_id::create("addition_mbx",this);
   if($test$plusargs("sha"))
   sha_mbx = sha::type_id::create("addition_mbx",this);

 














endfunction

endclass 









































