`timescale 1ns/1ps

module smart_home_controller(

    input clk,
    input reset,

    // Sensor Inputs
    input motion_sensor,
    input dark_sensor,
    input temp_high,
    input door_open,

    // Control Inputs
    input manual_mode,
    input manual_light,
    input manual_fan,
    input security_mode,

    // Appliance Outputs
    output reg light,
    output reg fan,
    output reg ac,
    output reg alarm,
    output reg energy_mode

);


// FSM States

parameter IDLE = 2'b00;
parameter NORMAL = 2'b01;
parameter SECURITY = 2'b10;
parameter ENERGY_SAVE = 2'b11;


reg [1:0] state;


// State Register

always @(posedge clk or posedge reset)
begin

    if(reset)
        state <= IDLE;

    else
    begin

        case(state)

        IDLE:
        begin
            if(security_mode)
                state <= SECURITY;

            else if(motion_sensor)
                state <= NORMAL;

            else
                state <= ENERGY_SAVE;

        end



        NORMAL:
        begin
            if(security_mode)
                state <= SECURITY;

            else if(!motion_sensor)
                state <= ENERGY_SAVE;

            else
                state <= NORMAL;
        end



        SECURITY:
        begin

            if(!security_mode)
                state <= IDLE;

            else
                state <= SECURITY;

        end



        ENERGY_SAVE:
        begin

            if(motion_sensor)
                state <= NORMAL;

            else
                state <= ENERGY_SAVE;

        end


        default:
            state <= IDLE;


        endcase

    end

end



// Output Control Logic

always @(*)
begin


    // Default outputs OFF

    light = 0;
    fan = 0;
    ac = 0;
    alarm = 0;
    energy_mode = 0;



    // Manual priority

    if(manual_mode)
    begin

        light = manual_light;
        fan = manual_fan;

    end



    // Security priority

    else if(state == SECURITY)
    begin

        if(door_open)
            alarm = 1;

    end



    // Normal automation

    else if(state == NORMAL)
    begin


        // Light automation

        if(motion_sensor && dark_sensor)
            light = 1;



        // Temperature control

        if(temp_high)
        begin
            fan = 1;
            ac = 1;
        end


    end



    // Energy saving mode

    else if(state == ENERGY_SAVE)
    begin

        energy_mode = 1;

    end


end


endmodule