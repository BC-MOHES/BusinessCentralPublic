pageextension 50199 "ExtSourceDocuments" extends "Source Documents"
{
    layout
    {
        addlast(Control1)
        {
            field("Fecha salida almacén"; "Fecha salida almacén")
            {
                ApplicationArea = All;
                // Visible = Visibility;
            }
        }
    }

    // trigger OnAfterGetRecord()
    // var
    //     SalesHeader: Record "Sales Header";
    // begin
    //     if "Source Document" = "Source Document"::"Sales Order" then begin
    //         SalesHeader.get(SalesHeader."Document Type"::Order, "Source No.");
    //         FechaSalidaAlmacen := SalesHeader."Fecha salida almacén";
    //         Visibility := true;
    //     end;
    // end;

    // var
    //     FechaSalidaAlmacen: Date;
    //     Visibility: Boolean;
}