puts "**** List Operations Lab ****"
set lst0 "Jan Mar April May"
set lst1 {June July August}
puts "list 0 is $lst0"
puts "list 1 is $lst1"
puts "Length of lst0 is [llength $lst0]"
puts "Third item of lst1 : [lindex $lst1 2]"
if {[lsearch -exact $lst1 Oct] >= 0} {
puts "Oct is existed in the list"
} else {
puts "Oct not existed in the list"
}
set lst0 [linsert $lst0 1 Feb]
puts "list 0 is $lst0"
lappend lst1 Sep Oct Nov Dec
puts "list 1 is $lst1"
set lst2 [concat $lst0 $lst1]
puts "list 2 is $lst2"
puts [lrange $lst2 0 end]
puts [join $lst2 ","]
for {set i 0} { $i < [llength $lst0]} {incr i} {
puts [string toupper [lindex $lst0 $i]]
} 
foreach item $lst1 {
	puts [string tolower $item]
}


