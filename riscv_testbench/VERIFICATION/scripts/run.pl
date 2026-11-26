#!/usr/bin/perl -w
use strict;
use FileHandle;
use Cwd qw(cwd);
use File::Path;
use List::Util qw(shuffle);

system("figlet PROJECT - Z ");

my $simulateFlag  = 1;
my ($day,$mon)    = (localtime)[3..5];
my $date          = sprintf("%02d_%02d",$day,$mon+1);
my $pwd           = cwd;
my $outdir        = "$pwd/${date}_report";
my @pass_tests    = ();
my @fail_tests    = ();
my $in_count      = 0;
my $out_count     = 0;
my $git_en        = $ARGV[0];
my $test          = $ARGV[1];
my $total_instr   = $ARGV[2];
my $oper_type     = $ARGV[3];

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

  if($simulateFlag) {
    simulate_test();
  }

  system("rm -rf x*");

  exit 0;  
}

##################################### END OF GIT ENABLE #######################################

else
{

  if($simulateFlag) {
    simulate_test();
  }
  
 system("rm -rf x*");

  exit 0; 
}

#################################### SUB-ROUTINE MODULE ########################################

sub simulate_test 
{
  my $pass = 0;
  my $seed =   int (rand(100000));
  if(defined $oper_type)
  {
    system("xrun -access +rwc -f ../uvme/compile_list.f -svseed $seed +UVM_TESTNAME=$test +define+UVM_REPORT_DISABLE_FILE_LINE +NO_OF_INSTRUCTIONS=$total_instr +OPERATION_TYPE=$oper_type -uvmhome CDNS-1.1d"); 
  }
  else
  { 
    system("xrun -access +rwc -f ../uvme/compile_list.f -svseed $seed +UVM_TESTNAME=$test +define+UVM_REPORT_DISABLE_FILE_LINE +NO_OF_INSTRUCTIONS=$total_instr +UVM_VERBOSITY=MEDIUM -uvmhome CDNS-1.1d");
  }
  if(open(FILE, "<", "xrun.log")) 
  {
    my $f = do {local $/;<FILE>};
    $pass = ($f =~ /UVM_ERROR\s*:\s*0\s*.*UVM_FATAL\s*:\s*0\s*/);
    my $simdir = "${outdir}/${test}_${seed}";
    mkpath($simdir) unless (-d $simdir);
    if(open (FILE1,'>',"${simdir}/${test}_${seed}.log"))
    {   
        print FILE1 $f;
    }
    close (FILE1);  
  
    if(open(FILE2,"<","input_instruction.log"))
    { 
      $in_count++ while(<FILE2>);
    }
    close(FILE2);    
    if(open(FILE3,"<","operated_instruction.log"))
    { 
      $out_count++ while(<FILE3>);
    }
    close(FILE3);    
    system("mv ./wave.shm ${simdir}/");
    system("mv ./input_instruction.log ${simdir}/");
    system("mv ./operated_instruction.log ${simdir}/");
    system("mv ./x* ${simdir}/");
  }
  open(FILE2, ">>", "${outdir}/${date}_report.log") or die $!;
  if($pass)
  {
    if(defined $oper_type)
    {
      print FILE2 "test_name:${test}  operation:${oper_type}  seed:${seed}  status:PASS\n";
    }
    else
    {
      print FILE2 "test_name:${test}  operation:ALL  seed:${seed}  status:PASS\n"; 
    }
  }
  else {
    if(defined $oper_type)
    {
      print FILE2 "test_name : ${test}     operation : ${oper_type}     seed : ${seed}     status : FAIL\n";
    }
    else
    {
      print FILE2 "test_name : ${test}     operation : ALL     seed : ${seed}     status : FAIL\n";
    }
    
  }
  close(FILE2);
  print "\n";
  system("cat ${outdir}/${date}_report.log");
  close (FILE);
}              

                   


