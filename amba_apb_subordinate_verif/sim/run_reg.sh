
DIR=../apb_tb/apb_master_tests_lib

if [[ $1 == "-h" ]]; then
    echo -e "\n\t\t###########################################################\n\t\t###########################################################\n"
    echo -e "\t\t<coverage>::\tCoverage regression mode\n\t\t<Verbosity>::\tSet UVM_VERBOSITY level\n\t\t<svseed>   ::\tSet svseed random/value\n\t\t<frequency>::\tGive frequency in mhz/ghz\n\t\t<mhz/ghz>  ::\tSelect frequency multiplier"
    echo -e "\t\tEXAMPLE    ::  ./run_reg.sh coverage UVM_NONE random 10 mhz"
    echo -e "\n\t\t###########################################################\n\t\t###########################################################\n"
elif [[ $1 == "coverage" ]]; then
    for file in "$DIR"/*.sv; do
        filename=$(basename "$file" .sv)
        if [[ "$filename" != "apb_base_test" && "$filename" != "apb_test_pkg" ]]; then
            ./run.sh coverage $filename $2 $3 $4 $5 $6
        fi
    done
fi
