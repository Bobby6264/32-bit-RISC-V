onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib Data_Memory_RAM_opt

do {wave.do}

view wave
view structure
view signals

do {Data_Memory_RAM.udo}

run -all

quit -force
