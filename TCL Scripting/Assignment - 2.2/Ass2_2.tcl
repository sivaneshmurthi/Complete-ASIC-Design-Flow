puts " **** Assignment - 2.2 ****"

set fh [open rtl.txt r]
set designs {}

while {[gets $fh line] >= 0} {
set line [string trim $line]
if {$line ne ""} {
lappend designs $line 
}
}
close $fh
puts "{$designs}"