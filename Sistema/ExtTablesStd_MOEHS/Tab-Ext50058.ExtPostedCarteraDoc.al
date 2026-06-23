tableextension 50058 "ExtPostedCarteraDoc" extends "Posted Cartera Doc."
{
    fields
    {
        field(50000; "Nombre proveedor"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field("Account No.")));
            Caption = 'Vendor name';
        }
    }
}