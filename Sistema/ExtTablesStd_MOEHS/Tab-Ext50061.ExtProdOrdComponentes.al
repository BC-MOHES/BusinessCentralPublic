tableextension 50061 "ExtProdOrdComponent" extends "Prod. Order Component"
{
    fields
    {
        field(50000; "Omitir componente"; Boolean)
        {
            Caption = 'Skip component';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Usuario := UserId;
            end;

        }
        field(50005; "Usuario"; Code[50])
        {
            Caption = 'Skip';
            DataClassification = ToBeClassified;
        }
    }
}