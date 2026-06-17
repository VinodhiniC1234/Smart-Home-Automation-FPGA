`timescale 1ns/1ps


module smart_home_tb;


// Inputs

reg clk;
reg reset;

reg motion_sensor;
reg dark_sensor;
reg temp_high;
reg door_open;

reg manual_mode;
reg manual_light;
reg manual_fan;

reg security_mode;


// Outputs

wire light;
wire fan;
wire ac;
wire alarm;
wire energy_mode;



// Instantiate DUT

smart_home_controller DUT(

.clk(clk),
.reset(reset),

.motion_sensor(motion_sensor),
.dark_sensor(dark_sensor),
.temp_high(temp_high),
.door_open(door_open),

.manual_mode(manual_mode),
.manual_light(manual_light),
.manual_fan(manual_fan),

.security_mode(security_mode),

.light(light),
.fan(fan),
.ac(ac),
.alarm(alarm),
.energy_mode(energy_mode)

);



// Clock generation

always
#5 clk = ~clk;



initial
begin


// waveform file

$dumpfile("smart_home.vcd");
$dumpvars(0,smart_home_tb);



clk = 0;


// Reset

reset = 1;

motion_sensor = 0;
dark_sensor = 0;
temp_high = 0;
door_open = 0;

manual_mode = 0;
manual_light = 0;
manual_fan = 0;

security_mode = 0;


#20;

reset = 0;



// Test 1
// Motion + dark = light ON

#10;

motion_sensor = 1;
dark_sensor = 1;


#20;


// Test 2
// Temperature high = fan AC ON

temp_high = 1;


#20;


// Test 3
// Security alarm

security_mode = 1;
door_open = 1;


#20;


// Test 4
// Manual override

security_mode = 0;

manual_mode = 1;
manual_light = 1;
manual_fan = 1;


#20;


// Test 5
// Energy saving

manual_mode = 0;
motion_sensor = 0;
temp_high = 0;


#30;



$finish;


end


endmodule