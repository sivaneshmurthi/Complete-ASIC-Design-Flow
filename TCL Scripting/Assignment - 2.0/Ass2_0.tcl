puts " **** Assignment 2.0 ****"
set cities {cairo alexandria damietta dakahlia faiyum sohag aswan}

set Cities_New {}

foreach loop $cities {
lappend Cities_New [string totitle $loop]
}

foreach loop $Cities_New {
puts $loop
}