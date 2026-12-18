onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+Data_Memory_RAM -L xpm -L blk_mem_gen_v8_4_4 -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.Data_Memory_RAM xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {Data_Memory_RAM.udo}

run -all

endsim

quit -force
