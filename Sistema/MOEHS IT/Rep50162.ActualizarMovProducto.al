report 50162 "Actualizar mov.producto"
{
    Caption = 'Actualizar mov producto';
    ProcessingOnly = true;
    Permissions = TableData "Item Ledger Entry" = rimd;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    group("Import from")
                    {
                        Caption = 'Import from';
                        field(g_texFileName; g_texFileName)
                        {
                            Caption = 'Workbook File Name';

                        }
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        MESSAGE('Proceso finalizado');
    end;

    trigger OnPreReport()
    begin
        ActualizarDatos;
    end;

    var
        g_texFileName: Text;

    local procedure ActualizarDatos()
    var

        LotNoInformation: record "Lot No. Information";
        MovProducto: record "Item Ledger Entry";

    begin
        MovProducto.reset;
        MovProducto.SETRANGE(Open, TRUE);
        IF MovProducto.FindSet() THEN begin
            repeat
                IF MovProducto."Lot No." <> '' THEN begin
                    IF LotNoInformation.GET(MovProducto."Item No.", MovProducto."Variant Code", MovProducto."Lot No.") THEN begin
                        MovProducto."Expiration Date" := LotNoInformation."Expiration Date";
                        MovProducto."Retest Date" := LotNoInformation."Retest Date";
                        MovProducto."Entry Date" := LotNoInformation."Entry Date";
                        MovProducto.Modify();
                    end;
                end;
            UNTIL MovProducto.Next = 0;
        end;

    end;
}

