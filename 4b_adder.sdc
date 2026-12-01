
#--------------------------------
# 4-bit Adder SDC Constraints
#--------------------------------

# Clock definition
create_clock -name clk -period 10 [get_ports clk]

# Clock uncertainty
set_clock_uncertainty 0.2 [get_clocks clk]

# Input delay constraints
set_input_delay 2 -clock clk [get_ports {A[0] A[1] A[2] A[3]}]
set_input_delay 2 -clock clk [get_ports {B[0] B[1] B[2] B[3]}]

# Output delay constraints
set_output_delay 2 -clock clk [get_ports {SUM[0] SUM[1] SUM[2] SUM[3]}]
set_output_delay 2 -clock clk [get_ports COUT]

# Input transition
set_input_transition 0.1 [get_ports {A[0] A[1] A[2] A[3]}]
set_input_transition 0.1 [get_ports {B[0] B[1] B[2] B[3]}]

# Output load
set_load 0.05 [get_ports {SUM[0] SUM[1] SUM[2] SUM[3]}]
set_load 0.05 [get_ports COUT]

#--------------------------------
# End of SDC
#--------------------------------
