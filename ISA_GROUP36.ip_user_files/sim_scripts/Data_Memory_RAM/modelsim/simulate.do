onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -L xpm -L blk_mem_gen_v8_4_4 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.Data_Memory_RAM xil_defaultlib.glbl

do {wave.do}

view wave
view structure
view signals

do {Data_Memory_RAM.udo}

run -all

quit -force
