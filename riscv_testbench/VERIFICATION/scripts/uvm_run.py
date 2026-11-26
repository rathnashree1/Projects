#!/usr/bin/env python
import os
from os import path
import pwd
import sys
from warnings import *
import time
import random
import keyword
import getopt
import argparse
import re
from datetime import date
from colorama import Fore,Back,Style

os.system("figlet -c PROJECT - Z")


simulateFlag  = 1
seconds       = time.time()                     #seconds passed since epoch
localtime     = time.ctime(seconds)             #to get current time
today         = date.today()                    #to getday
date          = today.strftime("%d_%m")         #to get date and month
pwd           = os.getcwd()                     #present(current) working directory path
outdir        = "{}/{}_report".format(pwd,date) #output directory

## NOTE: python firmware_run.py --help --> Command to run file and know the information about arguments

pass_tests    = []
fail_tests    = []
in_count      = 0
out_count     = 0
#n = str(sys.argv[1])
ap = argparse.ArgumentParser()
ap.add_argument("sim", type=str)
ap.add_argument("-g", "--git_en",       required=False, default=0,                  type=int, help="Git pull or git clone '1' --> enables RTL files git operations(clone and pull)") 
ap.add_argument("-t", "--test",         required=False, default="riscv_r_type_test",type=str, help="Test name")
ap.add_argument("-i", "--total_instr",  required=False, default=9000,               type=int, help="Total number of instructions")
ap.add_argument("-o", "--oper_type",    required=False, default="",                 type=str, help="Operation Type")

args = vars(ap.parse_args())                    #non-keyword arguments
#NAME = type
#print("Name : " + NAME)
print("printing Git:{}  Test:{}  Total_instructions:{}  Opeartion_type:{} ".format(int(args['git_en']),str(args['test']), int(args['total_instr']), str(args['oper_type']) ))


#################################### SUB-ROUTINE MODULE ########################################

def simulate_test(): 

    spass = 0
    seed = random.randint(0,100000)

    if args['oper_type']:
        os.system("xrun -access +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME={} +define+UVM_REPORT_DISABLE_FILE_LINE +NO_OF_INSTRUCTIONS={} +OPERATION_TYPE={} -uvmhome CDNS-1.1d".format(seed,args['test'],args['total_instr'],args['oper_type'])); 

    elif str(args['sim'])=="TEST":
        os.system("xrun -access +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME={} +define+UVM_REPORT_DISABLE_FILE_LINE +NO_OF_INSTRUCTIONS={} +UVM_VERBOSITY=MEDIUM -uvmhome CDNS-1.1d".format(seed,args['test'],args['total_instr']));
  
    FILE = open("xrun.log")
    if FILE: 
        if ('UVM_ERROR :    0' or 'UVM_FATAL :   0') in FILE.read():    #check for UVM error and FATAL error
            spass = 1
        simdir = '{}/{}_{}'.format(outdir,args['test'],seed)

        if not os.path.isdir(simdir):
             os.makedirs(simdir)                #create directory in sim

        with open("xrun.log") as f1:
            with open("{}/{}_{}.log".format(simdir,args['test'],seed),"w") as FILE1:
                for line in f1:
                    FILE1.write(line)           #write contents of xrun.log to test.log

            with open("input_instruction.log","r") as FILE2:
                for line in f1:
                    while FILE2:
                        in_count += 1

            with open("operated_instruction.log","r") as FILE3:
                for line in f1:
                    while FILE3:
                        out_count += 1 



        os.system("mv ./wave.shm {}/".format(simdir))
        os.system("mv ./x* {}/".format(simdir))
        os.system("mv ./input_instruction.log {}/".format(simdir))
        os.system("mv ./operated_instruction.log {}/".format(simdir))
        


    FILE2 = open("{}/{}_report.log".format(outdir,date),"a")

    if spass:  
        if(args['oper_type']):
            FILE2.write(Fore.GREEN + Style.BRIGHT +" ####################################################### \n test_name:{}  operation:{}  seed:{}  status:PASS\n".format(args['test'],args['oper_type'],seed) + Style.RESET_ALL)
                    
    
        else:
            FILE2.write(Fore.GREEN  + Style.BRIGHT +" ####################################################### \n test_name:{}  operation:ALL  seed:{}  status:PASS\n".format(args['test'],seed) + Style.RESET_ALL)
 
    else:
        if(args['oper_type']):
            FILE2.write (Fore.RED   + Style.BRIGHT +" ####################################################### \n test_name:{}     operation : {}     seed : {}     status : FAIL\n".format(args['test'],args['oper_type'],seed) + Style.RESET_ALL)

    
        else:
            FILE2.write (Fore.RED   + Style.BRIGHT +" ####################################################### \n test_name:{}     operation : ALL     seed : {}     status : FAIL\n".format(args['test'],seed) + Style.RESET_ALL)



    FILE2.close()
    os.system("cat {}/{}_report.log".format(outdir,date))
    FILE.close()    

################################## START OF GIT ENABLE  #########################################

############################## START OF RTL FILES OPERATIONS ######################################


if(args['git_en'] == 1):
    ##  CORE RTL Git Clone, Git Pull## 
    first1 = ()
    first2 = ()

    os.chdir ("../../RTL/CORE")
    os.system("ls | grep ZillaRV_Gen0 > temp.f")

    file1 = open ("temp.f")
    firstLine1 = file1.readline()

    file1.close()

    if (firstLine1 == "ZillaRV_Gen0\n"):
        print "RTL file Exist"
        print "Git Pulling Core RTL"
        os.chdir ("./ZillaRV_Gen0/")
        os.system("git pull")
        os.system ("rm -rf ../temp.f")
        os.chdir ("../../IP")

    else:
        print "Git Cloning Core RTL"
        os.system("git clone https://github.com/siddarth-frenustech/ZillaRV_Gen0")
        os.system ("rm -rf temp.f")
        os.chdir ("../IP")

    ## IP RTL Git Clone, Git Pull##
    os.system("ls | grep Zilla_IP_Verif > temp.f")
    file2 = open ("temp.f")
    firstLine2 = file2.readline()

    file2.close()

    if (firstLine2 == "Zilla_IP_Verif\n" ):
        print "RTL file Exist"
        print "Git Pulling IP RTL"
        os.chdir ("./Zilla_IP_Verif")
        os.system("git pull")
        os.system ("rm -rf ../temp.f")
        os.chdir ("../../../VERIFICATION/sim/")

    else:
        print "Git Cloning IP RTL"
        os.system("git clone https://github.com/chandanhp/Zilla_IP_Verif")
        os.system ("rm -rf temp.f")
        os.chdir ("../../VERIFICATION/sim/")
  
  
################################ END OF RTL FILES OPERATIONS ###################################

    if simulateFlag: 
        simulate_test()
    
    os.system("rm -rf x*")

    exit (0)  


##################################### END OF GIT ENABLE #######################################

else:

    if simulateFlag: 
        simulate_test() 

    os.system("rm -rf x*")

    exit (0)

                 


