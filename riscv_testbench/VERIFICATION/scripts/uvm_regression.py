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
import numpy
from datetime import date
from colorama import Fore,Back,Style

os.system("figlet -c PROJECT - Z")

simulateFlag  = 1
seconds       = time.time()                     #seconds passed since epoch
localtime     = time.ctime(seconds)             #to get current time
today         = date.today()                    #to getday
date          = today.strftime("%d_%m")         #to get date and month
pwd           = os.getcwd()                     #present(current) working directory path
regdir        = "{}/{}_regression_result".format(pwd,date) #register directory

if not os.path.isdir(regdir):
    os.makedirs(regdir)                #create directory in reg


## NOTE: python firmware_run.py --help --> Command to run file and know the information about arguments

ap = argparse.ArgumentParser()

ap.add_argument("-g", "--git_en",   required=False, default=0,                 type=int, help="Git pull or git clone '1' --> enables RTL files git operations(clone and pull)")
ap.add_argument("-f", "--iFile",    required=False, default="test_list.f",     type=str, help="Fortan source code file 'test_file.f' -->contains list of tests to run")
ap.add_argument("-c", "--cov_en",   required=False, default=1,                 type=int, help="Coverage enable '1' --> enables both code and functional coverage")

args = vars(ap.parse_args())                    #non-keyword arguments

print("printing Git:{}  iFile:{}  coverage_enable:{}".format(int(args['git_en']),str(args['iFile']),int(args['cov_en']) ))


tests          = []
pass_tests     = []
fail_tests     = []

FILE = open(args['iFile']).readlines()
random.shuffle(FILE)
for line in FILE: 
    print (line)

    if (bool(re.search(r'\w 'r'\d', line))):    #if a testname and iteration number is present in a line
        row = line.split(' ')
        iteration = int(row[1])
        for i in range(iteration):
            tests.append('{}'.format(row[0]))
    elif (bool(re.search(r'\w', line))):        #if only test name is given
        tests = line
    else:
        print ("*warning: ignored {}".format(line))
  
###################################### SUB-ROUTINE MODULES ##########################################

def simulate_test(test): 
  
    spass = 0;
    seed = random.randint(0,100000)
       
    if args['cov_en']:
        os.system("xrun -access +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME={} +define+UVM_REPORT_DISABLE_FILE_LINE -coverage all -covdut test_top -covworkdir /cov_work -covoverwrite -covfile ./cov_files/cov_cmd.cf -uvmhome CDNS-1.1d".format(seed,test)) 
    
    else:
        os.system("xrun -access +rwc -f ../uvme/compile_list.f  -svseed {} +UVM_TESTNAME={} +define+UVM_REPORT_DISABLE_FILE_LINE -uvmhome CDNS-1.1d".format(seed,test)) 
    
    FILE = open("xrun.log")
    if FILE:
        if ('UVM_ERROR :    0' or 'UVM_FATAL :   0') in FILE.read():    #check for UVM error and FATAL error
            spass = 1
        if(spass != 1):
            simdir = '{}/riscv_hexfile_test_{}'.format(regdir,seed)

            if not os.path.isdir(simdir):
                os.makedirs(simdir)                #create directory in sim

            with open("xrun.log") as f1:
                with open("{}/{}_{}.log".format(simdir,test,seed),"w") as FILE1:
                    for line in f1:
                        FILE1.write(line)           #write contents of xrun.log to hexfile.log   

            os.system("mv ./wave.shm {}/".format(simdir))
            os.system("mv ./x* {}/".format(simdir))
            os.system("mv ./input_instruction.log {}/".format(simdir))
            os.system("mv ./operated_instruction.log {}/".format(simdir))

      
        else:
            os.system("rm ./input_instruction.log")
            os.system("rm ./operated_instruction.log");
            os.system("rm -r ./wave.shm")
       
        if(spass):
            pass_tests = numpy.append(test,seed)
             
        else: 
            fail_tests = numpy.append(test,seed)
      
    FILE.close()
    



#******************************************************************
# report_test() - routine to report the test
#******************************************************************

def report_test():
    FILE = open("{}/{}_regression.log".format(regdir,date),"a")
    FILE.write(Fore.BLUE + Style.BRIGHT + "REGRESSION RESULTS\n" + Style.RESET_ALL)
    FILE.write("==================\n\n")
    FILE.write(Fore.GREEN + Style.BRIGHT + "PASSED TESTS: {}\n".format(pass_tests) + Style.RESET_ALL)
    for pass_test in pass_tests: 
        FILE.write("{}\n".format(pass_test))
  
    FILE.write("\n----------------\n")
    FILE.write(Fore.RED + Style.BRIGHT + "FAILED TESTS: {}\n".format(fail_tests) + Style.RESET_ALL)
    for fail_test in fail_tests:
        FILE.write("{}\n".format(fail_test))
  
    FILE.close()
    os.system("cat {}/{}_regression.log".format(regdir,date));
  

############################### START OF RTL FILES OPERATIONS ######################################

############################### START OF GIT ENABLE #############################################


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

################################# END OF RTL FILES OPERATIONS ###################################

    for test in tests:
        simulate_test(test)

    if simulateFlag: 
        report_test() 


#################################### END OF GIT ENABLE #############################################

else:
    for test in tests: 
        simulate_test(test)

    if simulateFlag: 
        report_test() 

  
   
if args['cov_en']:
    os.system("imc -exec ./cov_files/cov_merge.cmd")  
    os.system("mv cov_report.txt {}/".format(regdir))
    os.system("mv cov_report_html {}/".format(regdir))
    os.system("rm imc.log")
    os.system("rm mdv.log")
    os.system("rm imc.key")
    os.system("rm -r cov_work")

 
os.system("rm -rf x*");
exit (0)                        
