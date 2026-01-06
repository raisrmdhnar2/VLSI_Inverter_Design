v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 270 -240 270 -190 {lab=Vout}
N 210 -160 230 -160 {lab=Vin}
N 210 -270 210 -160 {lab=Vin}
N 210 -270 230 -270 {lab=Vin}
N 270 -220 300 -220 {lab=Vout}
N 180 -220 210 -220 {lab=Vin}
N 270 -320 270 -300 {lab=VDD}
N 270 -130 270 -110 {lab=GND}
N 270 -300 270 -270 {lab=VDD}
N 270 -160 270 -130 {lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 250 -160 0 0 {name=M1
W=1
L=0.15
nf=1 
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {sky130_fd_pr/pfet_01v8.sym} 250 -270 0 0 {name=M2
W=1
L=0.3
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'" 
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'" 
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {ipin.sym} 180 -220 0 0 {name=p1 lab=Vin}
C {opin.sym} 300 -220 0 0 {name=p3 lab=Vout
}
C {iopin.sym} 270 -320 3 0 {name=p2 lab=VDD}
C {iopin.sym} 270 -110 1 0 {name=p4 lab=GND
}
