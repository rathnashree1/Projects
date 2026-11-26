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
import pandas as pd

os.system("figlet -c PROJECT - Z")


simulateFlag  = 1
seconds       = time.time()                     #seconds passed since epoch
localtime     = time.ctime(seconds)             #to get current time
today         = date.today()                    #to getday
date          = today.strftime("%d_%m")         #to get date and month
pwd           = os.getcwd()                     #present(current) working directory path
outdir        = "{}/{}_report".format(pwd,date) #output directory

## NOTE: python firmware_run.py --help --> Command to run file and know the information about arguments

ap = argparse.ArgumentParser()

ap.add_argument("-g", "--git_en",   required=False, default=0,                 type=int, help="Git pull or git clone '1' --> enables RTL files git operations(clone and pull)")
ap.add_argument("-f", "--iFile",    required=False, default="function_test.f", type=str, help="Fortan source code file 'test_file.f' -->contains list of tests to run")
ap.add_argument("-s", "--spikerun", required=False, default=0,                 type=int, help="use argument '1' --> to enable Spike Run")
ap.add_argument("-v", "--verbosity",required=False, default="LOW",             type=str, help="use Verbosity level --> LOW or MEDIUM")
ap.add_argument("-c", "--cov_en",   required=False, default=1,                 type=int, help="Coverage enable '1' --> enables both code and functional coverage")


args = vars(ap.parse_args())                    #non-keyword arguments

print("printing Git:{}  iFile:{}  spikerun:{}  Verbosity:{}  coverage_enable:{}".format(int(args['git_en']),str(args['iFile']), int(args['spikerun']),str(args['verbosity']),int(args['cov_en']) ))

tests = []
firmware_test = []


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

def simulate_test(firmware_test): 

    os.chdir ("../firmware")
    os.system("make clean")
    os.system("make TEST={} TEST_CNT=5 CUST_TOOL=1 SPIKE_RUN=0".format(firmware_test))
    program_path = os.getcwd()
    file_path = "{}/programs/{}".format(program_path,firmware_test)
    os.chdir (pwd)
    os.system("cp {}/*inst.hex ./instruction.hex".format(file_path))
    os.system("cp {}/*data.hex ./mem_data.hex".format(file_path))
    os.system("mkdir ../RISCV_RTL")
    os.system("cp ../../RTL_SOURCE_FILES/CORE_RTL/* ../RISCV_RTL")
    
    spass = 0
    sfail = 0

    seed = random.randint(0,100000)
    
    if not args['cov_en']:
        os.system("xrun -access  +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +UVM_VERBOSITY={}  +{} -uvmhome CDNS-1.1d".format(seed,args['verbosity'],firmware_test))
    else:
        os.system("xrun -access  +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +UVM_VERBOSITY=LOW +{} -coverage all -covdut test_top -covworkdir /cov_work -covoverwrite -covfile ./cov_files/cov_cmd.cf -uvmhome CDNS-1.1d".format(seed,firmware_test))
    
    FILE = open("xrun.log")
    if FILE:
        if ('UVM_ERROR :    0' or 'UVM_FATAL :   0') in FILE.read():    #check for UVM error and FATAL error
            spass = 1
        simdir = '{}/riscv_hexfile_test_{}'.format(outdir,seed)

        if not os.path.isdir(simdir):
             os.makedirs(simdir)                #create directory in sim

        with open("xrun.log") as f1:
            with open("{}/riscv_hexfile_test_{}.log".format(simdir,seed),"w") as FILE1:
                for line in f1:
                    FILE1.write(line)           #write contents of xrun.log to hexfile.log

        os.system("mv ./wave.shm {}/".format(simdir))
        os.system("mv ./x* {}/".format(simdir))
        os.system("mv ./input_instruction.log {}/".format(simdir))
        os.system("mv ./operated_instruction.log {}/".format(simdir))


    if (args['spikerun']):
        os.system("python mem_to_data.py")
        os.chdir ("../firmware")
        os.system("make clean")

        os.system("make TEST={} SPIKE_RUN=1 TEST_CNT=5 CUST_TOOL=1  > spike_{}.log".format(firmware_test,seed))
        try:
            FILE3 = open("spike_{}.log".format(seed))
        except IOError:
            print ("File not found")
        if ('FAIL') in FILE3.read():
            sfail = 1

        FILE3.close()

    os.system("mv ./spike_{}.log {}/riscv_hexfile_test_{}".format(seed,outdir,seed))
    os.chdir ("../sim")

    FILE2 = open("{}/{}_report.log".format(outdir,date),"a")

    if spass:
        FILE2.write(Fore.BLUE + Style.BRIGHT + "####################################################### \n core_test:{}      seed:{}      status:PASS\n".format(firmware_test,seed) + Style.RESET_ALL)
  
    else: 
        FILE2.write(Fore.RED  + Style.BRIGHT + "####################################################### \n core_test:{}      seed:{}      status:FAIL\n".format(firmware_test,seed) + Style.RESET_ALL)
 
    if (args['spikerun']):
        if sfail:
            FILE2.write(Fore.RED   + Style.BRIGHT + "spike_test:{}        seed:{}      status:FAIL\n".format(firmware_test,seed) + Style.RESET_ALL)
  
        else: 
            FILE2.write(Fore.GREEN + Style.BRIGHT + "spike_test:{}        seed:{}      status:PASS\n".format(firmware_test,seed) + Style.RESET_ALL)
    
    FILE2.close()
    os.system("cat {}/{}_report.log".format(outdir,date))
    FILE.close()              

##################################### IMC Tool Chain ###############################################

def report_test():
       
       os.system("imc -exec ./cov_files/cov_merge.cmd")   
       os.system("mv cov_report.txt {}/".format(outdir))
       #os.system("mv cov_report_all.txt {}/".format(outdir))
       os.system("mv -f cov_report_html {}/".format(outdir))
       os.system("rm imc.log")
       os.system("rm mdv.log")
       os.system("rm imc.key")
       os.system("rm -r cov_work")  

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

################################ END OF RTL FILES OPERATIONS #################################

    for firmware_test in tests:
        simulate_test(firmware_test)

    if simulateFlag: 
        report_test()        

##################################### END OF GIT ENABLE ########################################### 

else:
    for firmware_test in tests: 
        simulate_test(firmware_test)

    if simulateFlag: 
        report_test()  

                     

os.system("rm -rf x*")
os.system("rm  *.hex")

exit(0)                         
                        

