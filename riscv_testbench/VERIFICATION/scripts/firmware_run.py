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
from datetime import date
from colorama import Fore,Back,Style


simulateFlag  = 1
seconds       = time.time()                     #seconds passed since epoch
localtime     = time.ctime(seconds)             #to get current time
today         = date.today()                    #to getday
date          = today.strftime("%d_%m")         #to get date and month
pwd           = os.getcwd()                     #present(current) working directory path
outdir        = "{}/{}_report".format(pwd,date) #output directory

## NOTE: python firmware_run.py --help --> Command to run file and know the information about arguments

ap = argparse.ArgumentParser()

ap.add_argument("-g", "--git_en",       required=False, default=0,              type=int, help="Git pull or git clone '1' --> enables RTL files git operations(clone and pull)")
ap.add_argument("-t", "--firmware_test",required=False, default="sanity_isa_1", type=str, help="Test name")
ap.add_argument("-s", "--spikerun",     required=False, default=0,              type=int, help="use argument '1' --> to enable Spike Run")
ap.add_argument("-a", "--aes",          required=False, default=128,            type=int, help="IF DEF Argument --> for AES")
ap.add_argument("-v", "--verbosity",    required=False, default="LOW",          type=str, help="use Verbosity level --> LOW or MEDIUM")
ap.add_argument("-rc", "--rtl_compile",    required=False, default=0,          type=str, help=" Argument 1 to complie RTL files")

args = vars(ap.parse_args())                    #non-keyword arguments

print("printing Git:{}  Test:{}  spikerun:{}  aes:{}  Verbosity:{} ".format(int(args['git_en']),str(args['firmware_test']), int(args['spikerun']), int(args['aes']), str(args['verbosity']) ))


os.chdir ("$firmware")                        #change directory
os.system("make clean")
os.system("make TEST={} CUST_TOOL=1 TEST_CNT=5 SPIKE_RUN=0 AES={}".format(args['firmware_test'],args['aes']))
program_path = os.getcwd()
file_path = "{}/programs/{}".format(program_path,args['firmware_test'])
os.chdir (file_path)
os.system("sh {}/pc.sh".format(pwd))
os.chdir (pwd)
os.system("cp {}/*inst.hex ./instruction.hex".format(file_path))
os.system("cp {}/*data.hex ./mem_data.hex".format(file_path))
seed = random.randint(0,100000)                 #random seed number generation


############################### SUB-ROUTINE MODULE ##############################################

def simulate_test(): 
 
    spass = 0
    sfail = 0

    if args['rtl_compile']:
        os.system("xrun -f ../../RTL/rtl_compile_list.f")


    if args['verbosity']:
        os.system("xrun -access +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +UVM_VERBOSITY={}  +{} -uvmhome CDNS-1.1d".format(seed,args['verbosity'],args['firmware_test']))
  
    else:
        os.system("xrun -access +rwc -f ../uvme/compile_list.f -svseed {} +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +UVM_VERBOSITY=LOW +{} -uvmhome CDNS-1.1d".format(seed,args['firmware_test']))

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
        #os.system("mv ./x* {}/".format(simdir))
        os.system("mv ./input_instruction.log {}/".format(simdir))
        os.system("mv ./operated_instruction.log {}/".format(simdir))
  
    os.system("python mem_to_data.py")
    os.chdir ("../firmware")

    if (args['spikerun']):
        os.system("make TEST={} CUST_TOOL=1 TEST_CNT=5  SPIKE_RUN=1 AES={} > spike_{}.log".format(args['firmware_test'],args['aes'],seed))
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
        FILE2.write(Fore.BLUE + Style.BRIGHT + "####################################################### \n core_test:{}      seed:{}      status:PASS\n".format(args['firmware_test'],seed) + Style.RESET_ALL)
  
    else: 
        FILE2.write(Fore.RED  + Style.BRIGHT + "####################################################### \n core_test:{}      seed:{}      status:FAIL\n".format(args['firmware_test'],seed) + Style.RESET_ALL)
 
    if (args['spikerun']):
        if sfail:
            FILE2.write(Fore.RED   + Style.BRIGHT + "spike_test:{}        seed:{}      status:FAIL\n".format(args['firmware_test'],seed) + Style.RESET_ALL)
  
        else: 
            FILE2.write(Fore.GREEN + Style.BRIGHT + "spike_test:{}        seed:{}      status:PASS\n".format(args['firmware_test'],seed) + Style.RESET_ALL)
    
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

############################### END OF GIT ENABLE ##############################################

else:

    if simulateFlag: 
        simulate_test()
     

#os.system("rm -rf x*")
os.system("rm  *.hex")

exit(0)                         

