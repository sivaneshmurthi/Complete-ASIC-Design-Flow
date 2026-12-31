puts " ***** Arrays & Procedures *****"
proc Avg {a} {
upvar $a arr
set size [array size arr]
set keys [array names arr]
set sum 0

foreach loop $keys {
set sum [expr $sum + $arr($loop)]}
return [expr $sum / $size]
}

array set Mohamed {Waves 70 Electronics 85 Control 65 Comm 78}
array set Ahmed {Waves 66 Electronics 80 Control 88 Comm 69}
array set Mostafa {Waves 72 Electronics 77 Control 70 Comm 88}

set Mohamed_average [Avg Mohamed]
puts "Mohamed average is $Mohamed_average %"

set Ahmed_average [Avg Ahmed]
puts "Ahmed average is $Ahmed_average %"

set Mostafa_average [Avg Mostafa]
puts "Mostafa average is $Mostafa_average %"
