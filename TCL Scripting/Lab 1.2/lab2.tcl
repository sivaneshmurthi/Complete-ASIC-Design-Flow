puts "**** String Manipulation Lab ****"
set  str1 "MahmoudAhmed@gmail.com"
set str2 "MostafaAli@hotmail.com"
set len1 [string length $str1]
puts "The length of str1 is $len1"
set str3 [string toupper [string range $str1 0 9]]
puts "str1 Email Name is $str3"
set str4 [string range $str2 11 17]
puts "Domain Name of str2 is $str4"
set str5 [string map {"@gmail." "@hotmail."} $str1]
puts "The new mail address is $str5"
if {[string match "*@gmail.com" $str1]} {
	puts "it is a gmail account."
} else {
	puts "it is not a gmail account."
}