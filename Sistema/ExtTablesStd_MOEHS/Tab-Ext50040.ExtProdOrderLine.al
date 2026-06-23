tableextension 50040 "ExtProdOrderLine" extends "Prod. Order Line"
{
    fields
    {
        field(50050; "Net Weight Container"; Decimal)
        {
            Caption = 'Net Weight Container';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                IF "Net Weight Container" <> 0 THEN
                    "Nº Etiquetas LIMS" := ROUND(Quantity / "Net Weight Container", 1, '>')
                ELSE
                    "Nº Etiquetas LIMS" := 1;

                IF "Nº Etiquetas LIMS" = 0 THEN
                    "Nº Etiquetas LIMS" := 1;
            end;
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
        field(50055; "Nº Etiquetas LIMS"; Integer)
        {
            Caption = 'No. of LIMS Labels';
            DataClassification = ToBeClassified;
        }

        field(50056; "Cantidad aprobada"; Decimal)
        {
            Caption = 'Approved amount';
            DataClassification = ToBeClassified;
        }
    }
}
