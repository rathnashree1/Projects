#!/usr/bin/perl -w
use strict;
use FileHandle;
use Cwd qw(cwd);
use File::Path;
use List::Util qw(shuffle);
system("figlet PROJECT - Z ");

my $simulateFlag   = 1;
my $pwd            = cwd;
my ($day,$mon)     = (localtime)[3..5];
my $date           = sprintf("%02d_%02d",$day,$mon+1);
my $regdir         = "$pwd/${date}_regression_result";
eval { mkpath($regdir) unless (-d $regdir)} or die "can't create log directory";
my $git_en         = $ARGV[0];     ## "1" -> enables RTL files git operations(clone and pull);
my $iFile          = $ARGV[1];     ## test_file.f -> Contains list of tests to run
my $cov_en         = $ARGV[2];     ## "1" -> enables both code and functional coverage
my @tests          = ();
my @pass_tests     = ();
my @fail_tests     = ();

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

############################### START OF RTL FILES OPERATIONS ######################################

if($git_en eq 1)
{
###  CORE RTL Git Clone, Git Pull## 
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

################################# END OF RTL FILES OPERATIONS ###################################

foreach my $test (@tests) 
{
  simulate_test($test);
}

if($simulateFlag) 
{
  report_test();
}
}

#################################### END OF GIT ENABLE #############################################
else
{

foreach my $test (@tests) 
{
  simulate_test($test);
}

if($simulateFlag) 
{
  report_test();       
}
}

###################################### SUB-ROUTINE MODULES ##########################################

sub simulate_test 
  {
    my $pass = 0;
    my ($test) = @_;
 #   my @test_seed = ();
 #   foreach my $seed (@test_seed) 
   {   
    my $seed = int (rand(100000));
   
    if(defined $cov_en)
    {
      system("xrun -access +rwc -f ../uvme/compile_list.f -svseed $seed +UVM_TESTNAME=$test +define+UVM_REPORT_DISABLE_FILE_LINE -coverage all -covdut test_top -covworkdir /cov_work -covoverwrite -covfile ./cov_files/cov_cmd.cf -uvmhome CDNS-1.1d"); 
    }
    else
    {  
      system("xrun -access +rwc -f ../uvme/compile_list.f  -svseed $seed +UVM_TESTNAME=$test +define+UVM_REPORT_DISABLE_FILE_LINE -uvmhome CDNS-1.1d"); 
    }
    if(open(FILE, "<", "xrun.log")) 
    {
      my $f = do {local $/;<FILE>};
      $pass = ($f =~ /UVM_ERROR\s*:\s*0\s*.*UVM_FATAL\s*:\s*0\s*/);
      if($pass != 1)
      {
        my $simdir = "${regdir}/${test}_${seed}";
        eval { mkpath($simdir) unless (-d $simdir)} or die "can't create log directory";
    
        if(open (FILE1,'>',"${simdir}/${test}_${seed}.log"))
        {   
          print FILE1 $f;
    
        }
        close (FILE1);    

        system("mv ./wave.shm ${simdir}/");
        system("mv ./input_instruction.log ${simdir}/");
        system("mv ./operated_instruction.log ${simdir}/");
        system("mv ./x* ${simdir}/");

      }
      else
      {
        system("rm ./input_instruction.log");
        system("rm ./operated_instruction.log");
        system("rm -r ./wave.shm");
      } 
      if($pass)
      {
        push @pass_tests, "test_name : ${test}    seed : ${seed}";
      }
      else 
      {
        push @fail_tests, "test_name : ${test}    seed : ${seed}";
      }
    close (FILE);
    }
 } }
   
if(defined $cov_en)
  {
       system("imc -exec ./cov_files/cov_merge.cmd");   
       system("mv cov_report.txt ${regdir}/");
       system("mv cov_report_html ${regdir}/");
       system("rm imc.log");
       system("rm mdv.log");
       system("rm imc.key");
       system("rm -r cov_work");

  }


#******************************************************************
# report_test() - routine to report the test
#******************************************************************

sub report_test {
#  my ($day,$mon) = (localtime)[3..5];
#  my $date = sprintf("%02d_%02d",$day,$mon+1);
  open(FILE, ">>", "${regdir}/${date}_regression.log") or die $!;
  print FILE "REGRESSION RESULTS\n";
  print FILE "==================\n\n";
  print FILE "PASSED TESTS: " . scalar @pass_tests . "\n";
  foreach my $pass_test (@pass_tests) {
    print FILE "$pass_test\n";
  }
  print FILE "\n----------------\n";
  print FILE "FAILED TESTS: " . scalar @fail_tests . "\n";
  foreach my $fail_test (@fail_tests) {
    print FILE "$fail_test\n";
  }
  close(FILE);
  print "\n";
  system("cat ${regdir}/${date}_regression.log");
}  

system("rm -rf x*");
exit 0;                        
