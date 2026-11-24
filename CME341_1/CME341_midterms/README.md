# CME341
CME341 Midterm notes

1. Using a lab computer (in Linux mode), create a directory called first midterm CME341.
Make a Quartus project within that directory called student circuit and the
make the top entity in that project student circuit. Use the Cyclone IVe
FPGA that is used on the DE2-115 boards, which has part number EP4CE115F29C7.
2. Download the files student circuit.sv, student circuit preamble.sv, and
student circuit.sdc and place them in the project directory.
3. Add the files student circuit.sv and student circuit preamble.sv to the
Quartus project: Project −→ add/remove files in project




Make a Modelsim project in the questa sim folder and add files student circuit.vo
and midterm 1 testbench.sv. 

Name the questa sim project the same as the test bench


Libraries:
cycloneive_ver
altera_ver
altera_mf_ver

Apply full visibility to all modules in optimization

Add signals clk, clear, seed, stimulus, student output, counter full bar and
accumulator output to the wave window.





B. Intel HEX Format (Lines Starting with :)

Each line follows :LLAAAATT[DD...]CC:

    LL: Byte count (hex)

    AAAA: Starting 16-bit address (hex)

    TT: Record type (00 = data, 01 = EOF)

    DD...: Data bytes

    CC: Two's-complement checksum
