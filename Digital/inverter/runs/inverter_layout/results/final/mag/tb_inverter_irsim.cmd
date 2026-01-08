
stepsize 10.0

analyzer Vin Vout

h VPWR; l VGND
h vccd1; l vssd1
h VPB; l VNB

l Vin
s 1

for {set i 1} {$i <= 3} {incr i} {
    
    h Vin
    s 1
    l Vin
    s 1
}

d Vin Vout
