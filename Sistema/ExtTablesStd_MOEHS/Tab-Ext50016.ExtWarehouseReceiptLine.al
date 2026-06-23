tableextension 50016 "ExtWarehouseReceiptLine" extends "Warehouse Receipt Line"
{
    fields
    {
        field(50000; "Envases almacenamiento"; Integer)
        {
            Caption = 'Storage containers';
            DataClassification = ToBeClassified;
        }
        field(50001; Observaciones; Text[250])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }

        field(50002; "No. Etiquetas LIMS"; Integer)
        {
            Caption = 'LIMS Labels No.';
            DataClassification = ToBeClassified;
        }
        field(50003; "No. de Unidades"; Integer)
        {
            Caption = 'No. of Units';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "No. Etiquetas LIMS" := "No. de Unidades";
            end;
        }
        field(50004; "No. pallets"; Integer)
        {
            Caption = 'No. of Units';
            DataClassification = ToBeClassified;
        }
    }
}
