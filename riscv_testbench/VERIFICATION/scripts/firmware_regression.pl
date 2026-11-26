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
system("figlet -c PROJECT - Z");

#my $sf;
my $simulateFlag  = 1;
#my $spass        = 0;
my ($day,$mon)    = (localtime)[3..5];
my $date          = sprintf("%02d_%02d",$day,$mon+1);
my $pwd           = cwd;
my $outdir        = "$pwd/${date}_report";
my $firmware_test = ();
my $git_en        = $ARGV[0];
my $iFile         = $ARGV[1];
my $verbosity     = $ARGV[3];
my $spikerun      = $ARGV[2];
my @tests         = ();

open(FILE, "<", $iFile) or die $!;
foreach my $line (shuffle <FILE>) {
  print $line;
  if($line =~/^\s*(\w+)\s+(\d+)\s*$/) {
    for(my $i = 0; $i < $2; $i++) {
      push @tests, $1;
    }
  } elsif($line =~/^\s*(\w+)\s*$/) {
    push @tests, $1;
  } else {
    print "*warning: ignored $line";
  }
}
close(FILE);

################################## START OF GIT ENABLE  #########################################

############################## START OF RTL FILES OPERATIONS ######################################

if($git_en eq 1)
{
##  CORE RTL Git Clone, Git Pull## 
  my @first1 = ();
  my @first2 = ();

  chdir "../../RTL/CORE";
  system("ls | grep ZillaRV_Gen0 > temp.f");

  open my $file1, '<', "temp.f"; 
  my $firstLine1 = <$file1>;
  if ($firstLine1 =~ s/(\w+).*//)
  {   
    push @first1,$1;
  }
  close $file1;

  if ($first1[0] eq "ZillaRV_Gen0" )
  {
    print "RTL file Exist \n Git Pulling Core RTL \n";
    chdir "./ZillaRV_Gen0/";
    system("git pull");
    system ("rm -rf ../temp.f");
    chdir "../../IP";
  }

  else
  {
    print "Git Cloning Core RTL \n";
    system("git clone https://github.com/siddarth-frenustech/ZillaRV_Gen0");
    system ("rm -rf temp.f");
    chdir "../IP";
  }

## IP RTL Git Clone, Git Pull##
  system("ls | grep Zilla_IP_Verif > temp.f");
  open my $file2, '<', "temp.f"; 
  my $firstLine2 = <$file2>;
  if ($firstLine2 =~ s/(\w+).*//)
    {
      push @first2,$1;  
    }
  close $file2;

  if ($first2[0] eq "Zilla_IP_Verif" )
  {
    print "RTL file Exist \n Git Pulling IP RTL \n";
    chdir "./Zilla_IP_Verif";
    system("git pull");
    system ("rm -rf ../temp.f");
    chdir "../../../VERIFICATION/sim/";
  }
  else
  {
    print "Git Cloning IP RTL \n";
    system("git clone https://github.com/chandanhp/Zilla_IP_Verif");
    system ("rm -rf temp.f");
    chdir "../../VERIFICATION/sim/";
  }
################################ END OF RTL FILES OPERATIONS ###################################

foreach my $firmware_test (@tests) 
{
  simulate_test($firmware_test);
}

if($simulateFlag) 
{
  report_test();
}

}
##################################### END OF GIT ENABLE ########################################### 

else
{
  foreach my $firmware_test (@tests) 
{
  simulate_test($firmware_test);
}

if($simulateFlag) 
{
  report_test();
}
      
}

###################################### SUB-ROUTINE MODULES ##########################################

sub simulate_test 
 {

 my ($firmware_test) = @_;
 chdir "../firmware";
 system("make clean");
 system("make TEST=$firmware_test TEST_CNT=5 CUST_TOOL=1 SPIKE_RUN=0");
 my $program_path = cwd;
 my $file_path = "$program_path/programs/$firmware_test";
 chdir $pwd;
 system("cp $file_path/*inst.hex ./instruction.hex");
 system("cp $file_path/*data.hex ./mem_data.hex");
 system("mkdir ../RISCV_RTL");
 system("cp ../../RTL_SOURCE_FILES/CORE_RTL/* ../RISCV_RTL");
  my $pass = 0;
  my $sfail = 0;

  my $seed = int (rand(100000));
  if(defined $verbosity)
  { 
    system("xrun -access  +rwc -f ../uvme/compile_list.f -svseed $seed +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +UVM_VERBOSITY=$verbosity +$firmware_test -uvmhome CDNS-1.1d");
  }
  else
  {
    
    system("xrun -access  +rwc -f ../uvme/compile_list.f -svseed $seed +UVM_TESTNAME=riscv_hexfile_test +define+UVM_REPORT_DISABLE_FILE_LINE +UVM_VERBOSITY=LOW +$firmware_test -coverage all -covdut test_top -covworkdir /cov_work -covoverwrite -covfile ./cov_files/cov_cmd.cf -uvmhome CDNS-1.1d");
  }
  if(open(FILE, "<", "xrun.log")) 
  {
    my $f = do {local $/;<FILE>};
    $pass = ($f =~ /UVM_ERROR\s*:\s*0\s*.*UVM_FATAL\s*:\s*0\s*/);
    my $simdir = "${outdir}/riscv_hexfile_test_${seed}";
    mkpath($simdir) unless (-d $simdir);
    if(open (FILE1,'>',"${simdir}/riscv_hexfile_test_${seed}.log"))
    {   
        print FILE1 $f;
    }
    close (FILE1); 
      
  
    system("mv ./wave.shm ${simdir}/");
    system("mv ./x* ${simdir}/");
    system("mv ./input_instruction.log ${simdir}/");
    system("mv ./operated_instruction.log ${simdir}/");
  }
  

if ($spikerun == 1 )
{
    system("python mem_to_data.py");
chdir "../firmware";
system("make clean");

    system("make TEST=$firmware_test SPIKE_RUN=1 TEST_CNT=5 CUST_TOOL=1  > spike_${seed}.log");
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
if ($spikerun == 1)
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

sub report_test {
       
       system("imc -exec ./cov_files/cov_merge.cmd");   
       system("mv cov_report.txt ${outdir}/");
       system("mv cov_report_all.txt ${outdir}/");
       system("mv cov_report_html ${outdir}/");
       system("rm imc.log");
       system("rm mdv.log");
       system("rm imc.key");
       #system("rm -r cov_work");
   }
   
system("rm -rf x*");
system("rm  *.hex");

exit 0;                         

