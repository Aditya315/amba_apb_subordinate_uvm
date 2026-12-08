//------------------------------------------------------
//   1. Specify list of dirs to look for included files
//------------------------------------------------------
+incdir+../apb_tb/apb_master_seq_libs/
+incdir+../apb_tb/apb_master_agent/
+incdir+../apb_tb/apb_master_env/
+incdir+../apb_tb/apb_master_tests_lib/

//------------------------------------------------------
//  2. Dirs to APB defines and interfaces
//------------------------------------------------------
../apb_tb/apb_master_defines/apb_defines.sv
../apb_tb/apb_master_agent/apb_interface.sv

//------------------------------------------------------
//  3. Specify list of dirs to look for included files
//------------------------------------------------------
../rtl/apb_slave.sv

//------------------------------------------------------
//  4. Dirs to test, env, agent, and seq package libs
//------------------------------------------------------
../apb_tb/apb_master_agent/apb_master_agent_pkg.sv
../apb_tb/apb_master_seq_libs/apb_seq_pkg.sv
../apb_tb/apb_master_env/apb_env_pkg.sv
../apb_tb/apb_master_tests_lib/apb_test_pkg.sv

//------------------------------------------------------
//  5. Dir to tb_top
//------------------------------------------------------
../apb_tb/apb_tb_top/tb_top.sv