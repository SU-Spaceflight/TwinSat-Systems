package ACS{
    part def  valve_coil;

    part def valve_seat;

    part def valve_body;
    part def Valve{
        part coil : valve_coil;
        part seat : valve_seat;
        part body : valve_body

    }
    part def ACS_Thrusters{
        part valve1 : Valve;
    }
    
        
    
            
    
    part def high_pressure_tranducer;
                
    part def low_pressure_tranducer;

    part def gas_filter;
                
    part def pressure_regulator;
    
    part def pressure_tranducer{
        part HighPressureTranducer : high_pressure_tranducer;
        part LowPressureTranducer : low_pressure_tranducer;
        part GasFilter : gas_filter;
        part PressureRegulator : pressure_regulator;
        
    }

    part def propellant_tank;
    
    part def reaction_wheel;

    part def sun_sensor;

    part def star_sensor;

    part def gyroscope;

    part def magnetometers;



}

        
