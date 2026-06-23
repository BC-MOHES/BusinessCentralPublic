tableextension 50017 "ExtReservationEntry" extends "Reservation Entry"
{
    fields
    {
        field(50050; "Net Weight Container"; Decimal)
        {
            Caption = 'Net Weight Container';
            DataClassification = ToBeClassified;
        }
        field(50051; "Gross Weight Container"; Decimal)
        {
            Caption = 'Gross Weight Container';
            DataClassification = ToBeClassified;
        }
        field(50052; "Net Weight Rest"; Decimal)
        {
            Caption = 'Net Weight Rest';
            DataClassification = ToBeClassified;
        }
        field(50053; "Gross Weight Rest"; Decimal)
        {
            Caption = 'Gross Weight Rest';
            DataClassification = ToBeClassified;
        }
        field(61000; "No. envases"; Integer)
        {
            Caption = 'Packages No.';
            DataClassification = ToBeClassified;
        }
        field(61001; "No. pallets"; Integer)
        {
            Caption = 'Pallets No.';
            DataClassification = ToBeClassified;
        }
        field(61002; "Etiquetas envases"; Boolean)
        {
            Caption = 'Packages Labels';
            DataClassification = ToBeClassified;
        }
        field(61003; "Etiquetas pallets"; Boolean)
        {
            Caption = 'Pallets Labels';
            DataClassification = ToBeClassified;
        }
        field(61004; "Retest Date"; Date)
        {
            Caption = 'Retest Date';
            DataClassification = ToBeClassified;
        }
        field(61005; "Status"; Code[20])
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            TableRelation = "Lot-/ Serial No. Status";
        }
        field(61006; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            DataClassification = ToBeClassified;
        }
        field(61007; "No. of Units"; Integer)
        {
            Caption = 'No. of Units';
            DataClassification = ToBeClassified;
        }
        field(61008; "Quarantine Date"; Date)
        {
            Caption = 'Quarantine Date';
            DataClassification = ToBeClassified;
        }

        field(61011; "External Lot No."; Text[30])
        {
            Caption = 'External Lot No.';
            DataClassification = ToBeClassified;
        }
        field(61014; "Envases LIMS por"; Option)
        {
            Caption = 'LIMS packages by';
            DataClassification = ToBeClassified;
            OptionMembers = Envases,Pallets;
        }
        field(61015; "NLotesFabricante"; Integer)
        {
            Caption = 'Manufacturer Lot Number';
            DataClassification = ToBeClassified;
        }
    }
}
