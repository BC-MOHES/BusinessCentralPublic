tableextension 50021 "ExtLocation" extends Location
{
    fields
    {
        field(50000; "Gestionar con LIMS"; Boolean)
        {
            Caption = 'Manage with LIMS';
            DataClassification = ToBeClassified;
        }
        field(50100; "Control variante"; Boolean)
        {
            Caption = 'Variant Control';
            DataClassification = ToBeClassified;
        }
        field(50150; "Control consumo"; Boolean)
        {
            Caption = 'Consumption Control';
            DataClassification = ToBeClassified;
        }
        field(50151; "Inventariable"; Boolean)
        {
            Caption = 'Inventariable';
            DataClassification = ToBeClassified;
        }
    }

    procedure PickForConsumption(): Boolean
    var
        ChangeLogManagement: Codeunit 423;
    begin
        // if ChangeLogManagement.ModuleSetupExists('CCWHS',true) then 
        //     exit("Pick for Consumptions");
        //
        // else
        //     exit("Require Pick");
    end;
}
