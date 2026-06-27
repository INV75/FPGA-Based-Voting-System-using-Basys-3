This Verilog module implements a 3-candidate FPGA voting system using the Digilent Basys 3 FPGA board.
The objective is to securely capture votes, manage asynchronous user inputs, track current tallies in internal registers and dynamically output the results using a multiplexed 7-segment display architecture.

Mechanical button presses (votebtt and nextbtt) are stabilized through edge-detection circuitry.
By registering signal states on successive clock edges, the module detects a single rising edge, successfully preventing contact bounce from registering as multiple false votes.

Votes are allocated dynamically based on a 3-bit selection switch input (s[2:0]). 
When a valid (debounced) vote is detected, a synchronous edge-triggered logic increments the corresponding candidate's 4-bit tracking register (count1, count2, or count3).

The system utilizes a time-multiplexed display system driven by the state of the (current_display) register to minimize pin count.
An active-low common anode signal (an) sequentially enables a single digit on the physical hardware while a dedicated behavioral decoding function maps the active candidate's binary count to its 7-bit active-low segment configuration (seg).

The design is fully self-contained and optimized for synthesis, placement, and routing via the AMD Vivado software.
It maps directly to onboard push-buttons for navigation, slide switches for candidate selection, and the 4-digit common-anode 7-segment display array for real-time visualization.
