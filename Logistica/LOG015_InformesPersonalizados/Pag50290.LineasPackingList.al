page 50290 "Cab Packing List"
{
    SourceTable = "Cab. Packing List";
    PageType = Card;
    //ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Tipo Registr"; "Tipo Registro")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Envío"; "Envío")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Documento origen"; "Documento origen")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Nº Pedido"; "Nº Pedido")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field(Producto; Producto)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Cdad. Pallets"; "Total Cdad. Pallets")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Cdad. Packages"; "Total Cdad. Packages")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Cdad. Lote"; "Total Cdad. Lote")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Peso Neto (Kg)"; "Total Peso Neto (Kg)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Peso Bruto (Kg)"; "Total Peso Bruto (Kg)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Vol. Real (m3)"; "Total Vol. Real (m3)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Vol. Ap. (m3)"; "Total Vol. Ap. (m3)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Fecha Preparación"; "Fecha Preparación")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Fecha Disponibilidad"; "Fecha Disponibilidad")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Albarán venta"; "Albarán venta")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Comment Posted"; "Comment Posted")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field(Commets; Commets)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Humidity Factor"; "Humidity Factor")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Peso Neto Humedo (Kg)"; "Total Peso Neto Humedo (Kg)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Total Peso Bruto Humedo (Kg)"; "Total Peso Bruto Humedo (Kg)")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
            }
            part(lineasPackingList; "Lineas Packing List")
            {
                ApplicationArea = All;
                SubPageLink = "Tipo Registro" = FIELD("Tipo Registro"), "Envío" = field("Envío");
            }
        }
    }


}