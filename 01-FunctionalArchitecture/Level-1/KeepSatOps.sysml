package KeepSatOpsActions {
    private import EPSActions::*;
    private import ThermalActions::*;
    action def KeepSatelliteOperational{
        action supplyPower : providePower;
        action keepSatelliteWithinThermalOpsLimits;
    }

}

package ThermalActions {
    
    action def RegulateTemperature{
        action regulate_internal_temperature : RegulateInternalTemperature;
        action regulate_external_temperature : RegulateExternalTemperature;
    }

    action def RegulateInternalTemperature{
        action regulate_excess_heat_from_power_systems : RegulatePowerSystemsHeat;
        action regulate_heat_from_electronics : RegulateElectronicsHeat;
        
    }

    action def RegulateExternalTemperature{
        action protect_from_solar_radiation: ProtectFromSolarRadiation;
        action protect_from_CMBR: ProtectFromCMBR;
        action protect_from_earth_radiation: ProtectFromEarthRadiation;
    }

    action def RegulatePowerSystemsHeat{
        action insulate_power_systems;
        action dissipate_heat_from_power_systems;
    }

    action def electronicsHeat{
        action insulate_electronics;
        action dissipate_heat_from_electronics;
    }

    action def ProtectFromSolarRadiation{
        action insulate_from_solar_radiation;
        action dissipate_solar_radiation;
    }


    action def ProtectFromCMBR{
        action insulate_from_CMBR;
        action dissipate_CMBR;
    }
    
    action def ProtectFromEarthRadiation{
        action insulate_from_earth_radiation;
        action dissipate_earth_radiation;
    }


}
package EPSActions {
    doc /* be able to provide power at all times  */
    
    action def takeInEnergyFromEnvironment{}
    action def ConvertEnergyIntoElectrical{}
    action def generatePower{
        action take_energy_from_env : takeInEnergyFromEnvironment;
        action convert_energy_to_electrical : ConvertEnergyIntoElectrical;
    }
    action def storeExcessPower{}
    action def releasePowerWhenSupplyDefecit{}
    action def handleSourceSwitching{}
    action def provideContinuousPowertoBus  {
        action store_power : storeExcessPower;
        action release_power : releasePowerWhenSupplyDefecit;
        action switch_sources : handleSourceSwitching;
    }
    action def supplyPower {
        action generate_power: generatePower;
        action provide_power_to_bus : provideContinuousPowertoBus;
    }

    action def RegulateVoltage{}
    action def RegulateCurrent{}
    action def RegulatePower{
        action regulate_voltage : RegulateVoltage;
        action regulate_current : RegulateCurrent;
    }

    action def DistributePowerToSubsystems{
        action distribute_to_prop;
        action distribute_to_thermal;
        action distribute_to_acs;
        action distribute_to_cdhs;
        action distribute_to_coms;
    }
    action def DistributePowerToPayload{}
    action def DistributePower{
        action distribute_power_to_SS : DistributePowerToSubsystems;
        action distribute_power_to_Payload :DistributePowerToPayload;
    }

    action def providePower{
        action supply_power : supplyPower;
        action regulate_power : RegulatePower;
        action distribute_power : DistributePower ;
    }
}

    

 
