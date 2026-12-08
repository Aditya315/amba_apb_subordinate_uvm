source /tools/script/bashrc_ius_15.2.08

if [[ $1 == "-h" ]]; then
    echo -e "\n\t\t####################################################################\n\t\t####################################################################\n"
    echo -e "\t\t<batch/gui>::\tModes to run\n\t\t<test_name>::\tGive test_name\n\t\t<Verbosity>::\tSet UVM_VERBOSITY level\n\t\t<svseed>   ::\tSet svseed random/value\n\t\t<frequency>::\tGive frequency in mhz/ghz\n\t\t<mhz/ghz>  ::\tSelect frequency multiplier"
    echo -e "\t\tEXAMPLE    ::\t./run.sh batch apb_reset_test UVM_NONE random 25 mhz"
    echo -e "\n\t\t####################################################################\n\t\t####################################################################\n"
elif [[ $1 == "batch" ]]; then
    irun -uvm -f filelist.f -access +rwc +UVM_TESTNAME=$2 +UVM_VERBOSITY=$3 -svseed $4 +clkFreq=$5 +$6 -timescale 1ns/1ns
elif [[ $1 == "gui" ]]; then
    irun -uvm -f filelist.f -access +rwc +UVM_TESTNAME=$2 +UVM_VERBOSITY=$3 -svseed $4 +clkFreq=$5 +$6 -timescale 1ns/1ns -gui
elif [[ $1 == "coverage" ]]; then
    irun -uvm -f filelist.f -coverage all -covoverwrite -covfile covfile.ccf -covtest $2 -access +rwc +UVM_TESTNAME=$2 +UVM_VERBOSITY=$3 -svseed $4 +clkFreq=$5 +$6 -timescale 1ns/1ns
fi