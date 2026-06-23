tableextension 50023 "Ext.Lot No. Information" extends "Lot No. Information"
{
    fields
    {
        field(50007; Finished; Option)
        {
            Caption = 'Finished';
            Description = '250';
            OptionMembers = " ",MC,MCJ;
        }
        field(50050; "Net Weight Container"; Decimal)
        {
            Caption = 'Net Weight Container';
            Description = 'MH041018';
        }
        field(50051; "Gross Weight Container"; Decimal)
        {
            Caption = 'Gross Weight Container';
            Description = 'MH041018';
        }
        field(50052; "Net Weight Rest"; Decimal)
        {
            Caption = 'Net Weight Rest';
            Description = 'MH041018';
        }
        field(50053; "Gross Weight Rest"; Decimal)
        {
            Caption = 'Gross Weight Rest';
            Description = 'MH041018';
        }
        field(50060; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            TableRelation = "Manufacturer Moehs";
            Description = 'P0021';

        }
        field(50070; "Manufacturer Name"; Text[50])
        {
            CalcFormula = Lookup("Manufacturer Moehs".Name WHERE(Code = FIELD("Manufacturer Code")));
            Caption = 'Manufacturer Name';
            Description = 'P0021';
            FieldClass = FlowField;
        }
        field(50080; Muestra; Boolean)
        {
            Caption = 'Sampling';
            Description = 'VCC';
            Editable = false;
        }
        field(50090; "Nº Envases almacén"; Integer)
        {
            Description = 'P0024';
            Caption = 'Envases recibidos';
        }
        field(50100; "Nº Envases muestra"; Integer)
        {
            Description = 'P0024';
            Caption = 'Envases a muestrear';
        }
        field(50110; "Fecha entrada"; Date)
        {
            Caption = 'Entry date';
            Description = '164';
        }
        field(50120; Observaciones; Text[250])
        {
            Description = 'TERMINALES VCC';
            Caption = 'Observations';
        }
        field(50130; "Inspección envases"; Boolean)
        {
            Description = '297';
            Caption = 'Inspection of transport, packaging, closures and seals';
            Editable = false;
        }
        field(50140; "Certificado limpieza"; Boolean)
        {
            Description = '297';
            Caption = 'Cleaning certificate';
            Editable = false;
        }
        field(50141; "Conforme especificaciones"; Boolean)
        {
            Description = '297';
            Caption = 'In accordance with specifications';
            Editable = false;
        }
        field(50150; CoA; Boolean)
        {
            Description = '297';
        }
        field(50160; "Sobrepresión sala muestreo"; Boolean)
        {
            Description = '297';
            Caption = 'Sampling room overpressure';
        }
        field(50170; "Observaciones recepción"; Text[250])
        {
            Description = '297';
            Caption = 'Reception Observations';
        }
        field(50180; "No. of Units"; Integer)
        {
            Caption = 'No. of Units';

            Editable = false;
        }
        field(50190; "External Lot No."; Text[30])
        {
            Caption = 'External Lot No.';

            Editable = true;
        }
        field(50200; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';

            Editable = false;
        }
        field(50210; Status; Code[20])
        {
            Caption = 'Status';
            Editable = true;
            TableRelation = "Lot-/ Serial No. Status";
        }
        field(50211; "Status Description"; Text[30])
        {
            CalcFormula = Lookup("Lot-/ Serial No. Status".Description WHERE(Code = FIELD("Status")));
            Caption = 'Status Description';
            Description = 'COM013';
            FieldClass = FlowField;
        }
        field(50220; "Quarantine Date"; Date)
        {
            Caption = 'Quarantine Date';
            Editable = false;
        }
        field(50230; "Retest Date"; Date)
        {
            Caption = 'Retest Date';
            Editable = false;
        }
        field(50240; "Warranty Date"; Date)
        {
            Caption = 'Warranty Date';
            Editable = false;
        }
        field(50250; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(50260; "Original Lot No."; Code[30])
        {
            Caption = 'Original Lot No.';
            Editable = false;
        }
        field(50270; "Entry Date"; Date)
        {
            Caption = 'Entry Date';
            Editable = true;
        }
        field(50271; "Entry Date Const"; Date)
        {
            Caption = 'Entry Date Const';
            Editable = true;
        }
        field(50280; "Item Description"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = Lookup(Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Editable = false;
        }

        field(50290; "En Homologación"; Boolean)
        {
            Caption = 'In Homologation';
            Editable = false;
        }
        field(50300; "Trading Unit No."; Code[20])
        {
            Caption = 'Trading Unit No.';
            Editable = false;
        }
        field(50310; "Lot No. Trading Unit"; Code[20])
        {
            Caption = 'Lot No. Trading Unit';
            Editable = false;
        }
        field(50320; "Fecha de creación"; Date)
        {
            Caption = 'Date of creation/manufacture';
            Editable = false;
        }
        field(50330; "Hora de creación"; Time)
        {
            Caption = 'Creation Hour';
            Editable = false;
        }
        field(50340; "Fecha caducidad"; Date)
        {
            Caption = 'Date of Expiry';
            Editable = false;
        }
        field(50350; "Lab Comments"; Text[2048])
        {
            Caption = 'Lab Comments';
            Editable = true;
        }
        field(50360; "ContainersQC"; Integer)
        {
            Caption = 'Muestras entregadas a QC';
            Editable = true;
        }

    }
}