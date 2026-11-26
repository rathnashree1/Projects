#define RAND_ARR_SEARCH(mb,tn)\
                      uint16_t rand_arr[10];\
					  uint16_t *p=rand_arr;\
					  for( uint8_t i = 0;i<10;i++)\
					  {  \
                          rand_arr[i] = (uint16_t)generate_random_num(mb);\
                           actual_result[(tn-1)*12 + i] = rand_arr[i];\
                      }\

#define PRINT_RESULT_AVERAGE(rslt_tb_int,rslt_tb_fract,rslt_full_int,rslt_full_fract)\
if((rslt_tb_int==rslt_full_int)&&(rslt_tb_fract==rslt_full_fract))\
    printf("Average: E-result = %u.%u, A-result = %u.%u : Status = [PASS] \n",rslt_full_int,rslt_full_fract,rslt_tb_int,rslt_tb_fract);\
else\
    printf("Average: E-result = %u.%u, A-result = %u.%u : Status = [FAIL] \n",rslt_full_int,rslt_full_fract,rslt_tb_int,rslt_tb_fract);\


