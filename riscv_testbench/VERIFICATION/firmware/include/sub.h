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
* File Name : sub.h

* Purpose :

* Creation Date : 10-11-2023

* Last Modified : Wed 15 Mar 2023 01:43:09 AM IST

* Created By :  

////////////////////////////////////////////////////////////////////////////////////////////////////////////////*/

#define C_SUB_TEST_U8(mb,op1,op2,rslt_tb,tn) \
					  uint16_t op1, op2; \
	                                  uint32_t rslt_tb; \
                                          op1 = (uint16_t)generate_random_num(mb); \
                                          op2 = (uint16_t)generate_random_num(mb); \
                                          _SUB_TEST_U16_( &op1, &op2, &rslt_tb); \
                                          actual_result[(tn-1)*3 + 0] = op1; \
                                          actual_result[(tn-1)*3 + 1] = op2; \
                                          actual_result[(tn-1)*3 + 2] = rslt_tb; \
                                          z_printf("\nunsigned int operand 1:%x \n",op1);\
                                          z_printf("\nunsigned int operand 2:%x \n",op2);\
                                          z_printf("\nunsigned int result : %x - %x = %x \n",op1,op2,rslt_tb);\
                                     //  rslt_tb = op1 -op2;
				                     // Macro for SUB test with spike - Assembly
#define C_SUB_TEST_U8_SPIKE(op1,op2,rslt_tb,rslt_spike,tn)  \
                                          uint16_t op1, op2; \
	                                      uint32_t rslt_tb; \
                                          uint32_t rslt_spike; \
                                          op1 = (uint16_t)data[(tn-1)*3 + 0]; \
                                          op2 = (uint16_t)data[(tn-1)*3 + 1]; \
                                          rslt_tb = (uint32_t)data[(tn-1)*3 + 2]; \
                                          rslt_spike = op1 -op2;
                                          //_SUB_TEST_U8_(&op1, &op2, &rslt_spike);
// For displaying results for uint8_t, uint16_t, uint32_t tests - For subtraction 
/*#define C_PRINT_RESULT_SUB_U8(op1,op2,a_result,e_result,test_num) \
					 if(a_result == e_result) \
					 	printf("Test/> [%3d] Sub uint8_t : %15X - %15X  : SPIKE_E-result = %15lX, Actual_TB-result = %15lX : Status = [PASS]\n", test_num,  op1, op2, e_result, a_result); \
					 else \
						printf("Test/> [%3d] Sub uint8_t : %15X - %15X  : SPIKE_E-result = %15lX, Actual_TB = %15lX : Status = [FAIL]\n", test_num,  op1, op2, e_result, a_result);


#define C_SUB_TEST_S8(mb,op1,op2,rslt_tb,tn) \
					  int8_t op1, op2; \
	                  int16_t rslt_tb; \
                                          op1 = (int8_t)generate_random_num(mb); \
                                          op2 = (int8_t)generate_random_num(mb); \
                                          _SUB_TEST_S8_( &op1, &op2, &rslt_tb); \
                                          actual_result[(tn-1)*3 + 0] = op1; \
                                          actual_result[(tn-1)*3 + 1] = op2; \
                                          actual_result[(tn-1)*3 + 2] = rslt_tb; \
                                          z_printf("\nsigned int operand 1:%x \n",op1);\
                                          z_printf("\nsigned int operand 2:%x \n",op2);\
                                          z_printf("\nsigned int result : %x - %x = %x \n",op1,op2,rslt_tb);\
                                     //  rslt_tb = op1 -op2;
				                     // Macro for SUB test with spike - Assembly
#define C_SUB_TEST_S8_SPIKE(op1,op2,rslt_tb,rslt_spike,tn)  \
                                          int8_t op1, op2; \
	                                      int16_t rslt_tb; \
                                          int16_t rslt_spike; \
                                          op1 = (int8_t)data[(tn-1)*3 + 0]; \
                                          op2 = (int8_t)data[(tn-1)*3 + 1]; \
                                          rslt_tb = (int16_t)data[(tn-1)*3 + 2]; \
                                          rslt_spike =(int16_t) (op1 -op2);
                                          //_SUB_TEST_U8_(&op1, &op2, &rslt_spike);
// For displaying results for uint8_t, uint16_t, uint32_t tests - For subtraction 
#define C_PRINT_RESULT_SUB_S8(op1,op2,a_result,e_result,test_num) \
					 if(a_result == e_result) \
					 	printf("Test/> [%3d] Sub uint8_t : %15X - %15X  : SPIKE_E-result = %15lX, Actual_TB-result = %15lX : Status = [PASS]\n", test_num,  op1, op2, e_result, a_result); \
					 else \
						printf("Test/> [%3d] Sub uint8_t : %15X - %15X  : SPIKE_E-result = %15lX, Actual_TB = %15lX : Status = [FAIL]\n", test_num,  op1, op2, e_result, a_result);

