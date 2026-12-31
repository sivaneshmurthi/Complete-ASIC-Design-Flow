puts " **** File I/O & Regsub Lab ****"

set fh [open interface.txt r]
set file_data [read $fh]
close $fh
set fh2 [open tb1.txt w+]

set in_ports [list IN Load Up Down CLK]
set out_ports [list High Counter Low]

regsub -all "input" $file_data "reg" file_data
regsub -all "output" $file_data "wire" file_data

foreach loop $in_ports {
regsub $loop $file_data "i_$loop;" file_data
}

foreach loop $out_ports {
regsub $loop $file_data "o_$loop;" file_data
}

puts $fh2 $file_data
close $fh2