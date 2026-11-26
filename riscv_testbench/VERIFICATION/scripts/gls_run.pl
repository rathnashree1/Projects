#!/usr/bin/perl -w
use strict;
use FileHandle;
use Cwd qw(cwd);
use File::Path;
use List::Util qw(shuffle);
use warnings;
use strict;
#use Term::ANSIColor;
use Term::ANSIColor qw(:constants);


#my $sf;
my $simulateFlag  = 1;
#my $spass        = 0;
my ($day,$mon)    = (localtime)[3..5];
my $date          = sprintf("%02d_%02d",$day,$mon+1);
my $pwd           = cwd;
my $outdir        = "$pwd/${date}_gls_report";
my $git_en        = $ARGV[0];
my $firmware_test = $ARGV[1];
my $uvm           = $ARGV[3];
my $total_instr   = $ARGV[2];
my $spikerun      = $ARGV[4];
my $aes           = $ARGV[5];
my $sdf_cmd       = "./sdf_max.cmd";

if (not defined $uvm)
{
chdir "../firmware";
system("make clean");
system("make TEST=$firmware_test CUST_TOOL=1 TEST_CNT=5 SPIKE_RUN=0 AES=$aes");
my $program_path = cwd;
my $file_path = "$program_path/programs/$firmware_test";
chdir "$file_path";
system("sh $pwd/pc.sh");
chdir $pwd;
system("cp $file_path/*inst.hex ./instruction.hex");
system("cp $file_path/*data.hex ./mem_data.hex");
}
my $seed = int (rand(100000));
################################## START OF GIT ENABLE  #########################################

############################## START OF RTL FILES OPERATIONS ######################################
if($git_en eq 1)
{
  chdir "../../RTL/";
  system("ln -s /home/sgeuser51/Desktop/Z-synthesis/new_rtl_22June/run1/outputs_Jun21-23:49:54/");
  chdir "../VERIFICATION/sim/";
}

if($simulateFlag) 
{
  simulate_test();
}

sub simulate_test 
 {
  my $pass = 0;
  my $sfail = 0;
  if(defined $uvm)
  { 
    system("xrun -access +rwc -f ../uvme/gls_compile_list.f -svseed $seed +UVM_TESTNAME=$firmware_test +define+UVM_REPORT_DISABLE_FILE_LINE +define+GLS_SIM +NO_OF_INSTRUCTIONS=$total_instr +UVM_VERBOSITY=MEDIUM -uvmhome CDNS-1.1d -sdf_cmd_file $sdf_cmd -input gls.tcl");
#    system("xrun -access +rwc -f ../uvme/gls_compile_list.f -svseed $seed +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +define+GLS_SIM +UVM_VERBOSITY=$verbosity +$firmware_test -uvmhome CDNS-1.1d -sdf_cmd_file $sdf_cmd -input gls.tcl");
  }
  else
  {
    system("xrun -access +rwc -f ../uvme/gls_compile_list.f -svseed $seed +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +define+GLS_SIM +UVM_VERBOSITY=LOW +$firmware_test -uvmhome CDNS-1.1d -sdf_cmd_file $sdf_cmd -input gls.tcl");
  }
  if(open(FILE, "<", "xrun.log")) 
  {
    my $f = do {local $/;<FILE>};
    $pass = ($f =~ /UVM_ERROR\s*:\s*0\s*.*UVM_FATAL\s*:\s*0\s*/);
    my $simdir = "${outdir}/riscv_hexfile_test_${seed}";
    mkpath($simdir) unless (-d $simdir);
    if(open (FILE1,'>',"${simdir}/${firmware_test}_${seed}.log"))
    {   
        print FILE1 $f;
    }
    close (FILE1);  
 
      system("mv ./wave.shm ${simdir}/");
      system("mv ./x* ${simdir}/");
      system("mv ./input_instruction.log ${simdir}/");
      system("mv ./operated_instruction.log ${simdir}/");
  }
  
system("python mem_to_data.py");
chdir "../firmware";
##system("make clean");

if (defined $spikerun)
{
    system("make TEST=$firmware_test CUST_TOOL=1 TEST_CNT=5  SPIKE_RUN=1 AES=$aes > spike_${seed}.log");
open(FILE3, "<", "spike_${seed}.log") or die ("File not found"); 
    my $sf = do {local $/;<FILE3>};
    $sfail = ($sf =~ /Status\s*.*FAIL/);
close (FILE3);
}
  system("mv ./spike_${seed}.log ${outdir}/riscv_hexfile_test_${seed}");
chdir "../sim";

open(FILE2, ">>", "${outdir}/${date}_report.log") or die $!;
  if($pass)
  {
    print FILE2 BOLD BLUE "#######################################################\ncore_test:${firmware_test}         seed:${seed}       status:PASS\n" , RESET; 
  }
  else {
     print FILE2 BOLD RED "###################################################\ncore_test :${firmware_test}        seed : ${seed}       status : FAIL\n", RESET;
  }
if (defined $spikerun)
{
if($sfail)
  {
     print FILE2 BOLD RED "spike_test:${firmware_test}       seed : ${seed}       status : FAIL\n ", RESET;  
  }
  else {
    print  FILE2 GREEN "spike_test:${firmware_test}         seed:${seed}       status:PASS\n ", RESET; 
  }
 }   
  close(FILE2);
  print "\n";
  system("cat ${outdir}/${date}_report.log");
  close (FILE);
}              


system("rm -rf x*");
system("rm  *.hex");

exit 0;                         

