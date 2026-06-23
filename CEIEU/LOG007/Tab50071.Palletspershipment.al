table 50071 "Pallets per shipment"
{
    //Q17187 LOG007
    Caption = 'Pallets per shipment'; //Pallets por envío
    DataClassification = ToBeClassified;
    DataPerCompany = true;

    fields
    {
        field(1; "Pallet Code"; Code[20])
        {
            Caption = 'Pallet Code';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = const(Pallet));
        }
        field(2; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            DataClassification = ToBeClassified;
            TableRelation = "Transport Method".Code;
        }
        field(3; "Min. Num. of Packages"; Integer)
        {
            Caption = 'Min. Num. of Packages';
            DataClassification = ToBeClassified;
        }
        field(4; "Max. Num. of Packages"; Integer)
        {
            Caption = 'Max. Num. of Packages';
            DataClassification = ToBeClassified;
        }
        field(5; "Small Pallet"; Boolean)
        {
            Caption = 'Small Pallet';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Pallet Code", "Transport Method")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Pallet Code", "Transport Method")
        {
        }
    }
}
