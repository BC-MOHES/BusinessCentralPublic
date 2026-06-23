report 50110 "Etiquetas OVERPACK uno"
{
    // 150 27.10.20 VCC: Etiquetas logística
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/LOG028_EtiquetasOverpack/EtiquetasOVERPACKUno.rdl';


    dataset
    {
        dataitem("Sales Line"; 37)
        {
            column(PesoNeto; TotalPesoNeto)
            {
            }
            column(Producto; Producto)
            {
            }
            column(Empresa; CompanyInformation.Name)
            {
            }

            trigger OnAfterGetRecord()
            var
                SalesHeader: Record 36;
                CabeceraPackingList: Record 50038;
                CabeceraPrePackingList: Record "Cab. Pre-Packing List";
                Item: Record 27;
            begin
                SalesHeader.GET("Document Type", "Document No.");
                TotalPesoNeto := 0;
                Producto := '';
                //mirar si está en Packing

                CabeceraPrePackingList.RESET;
                CabeceraPrePackingList.SETRANGE("Documento origen", CabeceraPrePackingList."Documento origen"::"Sales Order");
                CabeceraPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
                IF CabeceraPrePackingList.FINDFIRST THEN BEGIN
                    CabeceraPrePackingList.CALCFIELDS("Total Peso Neto (Kg)");
                    TotalPesoNeto := CabeceraPrePackingList."Total Peso Neto (Kg)";
                END;


                Item.GET("Sales Line"."No.");
                Producto := COPYSTR(Item."ADR Description", 1, 7);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInformation.GET;
    end;

    var
        TotalPesoNeto: Decimal;
        CompanyInformation: Record 79;
        Producto: Code[20];
}

