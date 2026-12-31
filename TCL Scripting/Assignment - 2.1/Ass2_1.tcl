puts "**** Writing Verilog Block Interface ****"

set modname "Up_Dn_Counter"

set in_ports {IN Load Up Down CLK}
set in_ports_width {4 1 1 1 1}

set out_ports {High Counter Low}
set out_ports_width {1 4 1}

proc port_decl {dir name width} {
if {$width > 1} {
 set range "\[[expr {$width - 1}]:0\]"
    } else {
        set range ""
    }
    return [format "%-8s %-7s %s" $dir $range $name]
}

set decls {}
foreach name $in_ports width $in_ports_width {
    lappend decls [port_decl input $name $width]
}
foreach name $out_ports width $out_ports_width {
    lappend decls [port_decl output $name $width]
}

puts "module $modname ("
puts [join $decls ",\n"]
puts ");"