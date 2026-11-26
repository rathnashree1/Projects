//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/////////////////////////Copyright © 2022 PravegaSemi PVT LTD., All rights reserved//////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
//All works published under Zilla_Gen_0 by PravegaSemi PVT LTD is copyrighted by the Association and ownership  // 
//of all right, title and interest in and to the works remains with PravegaSemi PVT LTD. No works or documents  //
//published under Zilla_Gen_0 by PravegaSemi PVT LTD may be reproduced,transmitted or copied without the express//
//written permission of PravegaSemi PVT LTD will be considered as a violations of Copyright Act and it may lead //
//to legal action.                                                                                         //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
/*////////////////////////////////////////////////////////////////////////////////////////////////////////////////
* File Name : c_testmacro.h

* Purpose :

* Creation Date : 20-10-2023

* Last Modified : Wed 08 Nov 2023 03:15:47 PM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/
//


#define C_ADD_TEST_U8(mb,oper1,oper2,rslt_full,tn); \
					  uint8_t oper1, oper2; \
	                                  uint16_t rslt_full; \
                                          oper1 = (uint8_t)generate_random_num(mb); \
                                          oper2 = (uint8_t)generate_random_num(mb); \
                                          _ADD_TEST_U8_(&oper1, &oper2, &rslt_full); \
                                          actual_result[(tn-1)*3 + 0] = oper1; \
                                          actual_result[(tn-1)*3 + 1] = oper2; \
                                          actual_result[(tn-1)*3 + 2] = rslt_full; \
                                          z_printf("operand 1:%x\n",oper1);\
                                          z_printf("operand 2:%x\n",oper2);\
                                          z_printf("result : %x + %x = %x\n",oper1,oper2,rslt_full);\

                                          //rslt_full = oper1 + oper2 ;   \

#define C_ADD_TEST_U8_SPIKE(op1,op2,rslt_full,rslt_tb,tn)  \
                                          uint8_t op1, op2; \
	                                  uint16_t rslt_full; \
                                          uint16_t rslt_tb; \
                                          op1 = (uint8_t)data[(tn-1)*3 + 0]; \
                                          op2 = (uint8_t)data[(tn-1)*3 + 1]; \
                                          rslt_tb = (uint16_t)data[(tn-1)*3 + 2]; \
                                          _ADD_TEST_U8_(&op1, &op2, &rslt_full);


// For displaying Addition results for uint8_t, uint16_t, uint32_t tests 
#define C_PRINT_RESULT_ADD_U(op1,op2,a_result,e_result,test_num) \
					 if(a_result == e_result) \
					 	printf("Test/> [%d] Add uint8_t : %x + %x  : E-result = %x, A-result = %x : Status = [PASS]\n", test_num,  op1, op2, e_result, a_result); \
					 else \
						printf("Test/> [%d] Add uint8_t : %x + %x  : E-result = %x, A-result = %x : Status = [FAIL]\n", test_num,  op1, op2, e_result, a_result);





///////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////    ANDOPERATION   ///////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////


// unsigned 8 + unsigned 8 = 8  unsigned
#define C_AND_TEST_U8(mb,oper1,oper2,rslt_full,tn);\
					  uint8_t oper1, oper2;\
	                                  uint8_t rslt_full;\
                                          oper1 = (uint8_t)generate_random_num(mb);\
                                          oper2 = (uint8_t)generate_random_num(mb);\
                                          rslt_full = oper1 & oper2;\
                                          actual_result[(tn-1)*3 + 0] = oper1;\
                                          actual_result[(tn-1)*3 + 1] = oper2;\
                                          actual_result[(tn-1)*3 + 2] = rslt_full;\
                                          z_printf("operand 1:%x\n",oper1);\
                                          z_printf("operand 2:%x\n",oper2);\
                                          z_printf("result from operator : %x & %x = %x\n",oper1,oper2,rslt_full);\
                                          
#define C_AND_TEST_U8_SPIKE(op1,op2,rslt_full,rslt_tb,tn)  \
                                          uint8_t op1, op2; \
	                                      uint8_t rslt_full; \
                                          uint8_t rslt_tb; \
                                          op1 = (uint8_t)data[(tn-1)*3 + 0]; \
                                          op2 = (uint8_t)data[(tn-1)*3 + 1]; \
                                          rslt_tb = (uint8_t)data[(tn-1)*3 + 2]; \
                                     rslt_full = op1 & op2;\

#define C_AND_ASM_TEST_U8(mb,oper1,oper2,rslt_full,tn);\
					  uint8_t oper1, oper2;\
	                                  uint8_t rslt_full;\
                                          oper1 = (uint8_t)generate_random_num(mb);\
                                          oper2 = (uint8_t)generate_random_num(mb);\
                                          _AND_TEST_U8_(&oper1, &oper2, &rslt_full);\
                                          actual_result[(tn-1)*3 + 0] = oper1;\
                                          actual_result[(tn-1)*3 + 1] = oper2;\
                                          actual_result[(tn-1)*3 + 2] = rslt_full;\
                                          z_printf("operand 1:%x\n",oper1);\
                                          z_printf("operand 2:%x\n",oper2);\
                                          z_printf("result from assemble code : %x & %x = %x\n",oper1,oper2,rslt_full);\
                                           
// For displaying And operation results for uint8_t, tests 
#define C_PRINT_RESULT_AND_U(op1,op2,a_result,e_result,test_num) \
					 if(a_result == e_result) \
					 	printf("Test/> [%d] And uint8_t : %x & %x  : E-result = %x, A-result = %x : Status = [PASS]\n", test_num,  op1, op2, e_result, a_result); \
					 else \
						printf("Test/> [%d] And uint8_t : %x & %x  : E-result = %x, A-result = %x : Status = [FAIL]\n", test_num,  op1, op2, e_result, a_result);


