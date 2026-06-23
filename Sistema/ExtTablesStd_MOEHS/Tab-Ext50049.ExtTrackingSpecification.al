tableextension 50049 "ExtTrackingSpecification" extends "Tracking Specification"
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
            Caption = 'No. packaging';
            DataClassification = ToBeClassified;
        }
        field(61001; "No. pallets"; Integer)
        {
            Caption = 'No. pallets';
            DataClassification = ToBeClassified;
        }
        field(61002; "Etiquetas envases"; Boolean)
        {
            Caption = 'Packaging labels';
            DataClassification = ToBeClassified;
        }
        field(61003; "Etiquetas pallets"; Boolean)
        {
            Caption = 'Pallets labels';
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
        // field(61009; "Trading Unit No."; Code[20])
        // {
        //     Caption = 'Trading Unit No.';
        //     DataClassification = ToBeClassified;
        // }
        // field(61010; "Lot No. Trading Unit"; Code[20])
        // {
        //     Caption = 'Lot No. Trading Unit';
        //     DataClassification = ToBeClassified;
        // }
        field(61011; "External Lot No."; Text[30])
        {
            Caption = 'External Lot No.';
            DataClassification = ToBeClassified;
        }

        field(61012; "LIMS Labels Number"; Integer)
        {
            Caption = 'LIMS Labels Number';
            DataClassification = ToBeClassified;
        }

        field(61013; "Lot No. Quality"; Code[20])
        {
            Caption = 'Lot No. Quality';
            DataClassification = ToBeClassified;
        }
        field(61014; "Envases LIMS por"; Option)
        {
            Caption = 'LIMS packaging by';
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