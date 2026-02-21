set hardware_model [exec system_profiler SPHardwareDataType | grep "Model Name: "]
set print_serial [exec system_profiler SPHardwareDataType | grep "Serial Number"]

set cpu_model [exec system_profiler SPHardwareDataType | grep "Processor Name: "]
set cpu_speed [exec system_profiler SPHardwareDataType | grep "Processor Speed: "]
set cpu_cores [exec system_profiler SPHardwareDataType | grep "Number of Processors: "]
set cpu_threads [exec system_profiler SPHardwareDataType | grep "Total Number of Cores: "]
set cpu_L2 [exec system_profiler SPHardwareDataType | grep "L2 Cache"]
set cpu_L3 [exec system_profiler SPHardwareDataType | grep "L3 Cache: "]

set cycle_count [exec system_profiler SPPowerDataType | grep "Cycle Count"]
set battery_design [exec ioreg -l -w0 | grep "DesignCapacity"]
set battery_current [exec ioreg -l -w0 | grep "MaxCapacity"]

set memory_size [exec system_profiler SPMemoryDataType | grep "Size" ]
set memory_speed [exec system_profiler SPMemoryDataType | grep "Speed" ]
set memory_type [exec system_profiler SPMemoryDataType | grep "Type" ]

puts "=== Hardware =================================="
puts $hardware_model
puts $print_serial

puts "=== CPU ======================================="
puts $cpu_model
puts $cpu_speed
puts $cpu_cores
puts $cpu_threads
puts $cpu_L2
puts $cpu_L3

puts "=== Battery ==================================="
puts $cycle_count
puts $battery_current
puts $battery_design

puts "=== Memory ===================================="
puts $memory_size
puts $memory_speed
puts $memory_type
