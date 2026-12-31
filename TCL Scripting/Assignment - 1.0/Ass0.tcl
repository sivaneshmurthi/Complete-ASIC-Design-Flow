puts " **** Logical Operations ****"
set a 5
set b -1
set c 0
set var0 [expr $a && $c]
puts "A logical AND C is $var0"
set var1 [expr $a || $c]
puts "A logical OR B is $var1"