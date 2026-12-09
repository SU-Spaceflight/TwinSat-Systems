package EPSParts {
    private import KeepSatOpsActions::*;
    private import EPSActions::*;
    
    part def powerDistributionUnit{}

    part def currentRegulator{}

    part def VoltageRegulator{}

    part def PowerRegulatorAssembly{
        part voltage_regulator : VoltageRegulator;
        part current_regulator : currentRegulator;
    }

    part def Batteries{}


}