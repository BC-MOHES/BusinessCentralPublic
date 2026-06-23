tableextension 50060 "ExtWarehouseRequest" extends "Warehouse Request"
{
    fields
    {
        field(50000; "Fecha salida almacén"; Date)
        {
            Caption = 'Warehouse exit date';
            FieldClass = FlowField;
            // CalcFormula = Min("Sales Line".Description WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No."), Type = CONST(Item)));
            CalcFormula = lookup("Sales Header"."Fecha salida almacén" where("Document Type" = filter('Order'), "No." = field("Source No.")));
        }
    }
}