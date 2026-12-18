onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib Instruction_Cache_ROM_opt

do {wave.do}

view wave
view structure
view signals

do {Instruction_Cache_ROM.udo}

run -all

quit -force
