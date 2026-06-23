report 50090 "Cambio Estado Etiquetas"
{

    ProcessingOnly = true;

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
                    group("Campos")
                    {
                        Caption = 'Campos';
                        field(Lot_No; Lot_No)
                        {
                            Caption = 'Nº Lote';

                            trigger OnAssistEdit()
                            begin
                                //UploadFile;
                            end;

                            trigger OnValidate()
                            begin
                                //UploadFile;
                            end;
                        }
                        field(Cantidad_Etiquetas; Cantidad_Etiquetas)
                        {
                            Caption = 'Cantidad etiquetas';

                            trigger OnAssistEdit()
                            begin
                                //UploadFile;
                            end;

                            trigger OnValidate()
                            begin
                                //UploadFile;
                            end;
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

    var
        lc_CambioEstado: Record 50016;
        lc_Item: Record 27;
        lc_Lote: Record 6505;
        lc_Company: Record 79;
        lc_CambioEstadoEtiqueta: Record "Impresion etiquetas";
        Lot_No: Code[50];
        Cantidad_Etiquetas: Integer;
        contador: Integer;


    trigger OnPostReport()
    begin

        MESSAGE('Proceso finalizado');
    end;

    trigger OnPreReport()
    begin
        ActualizarEtiquetas;
    end;

    procedure ActualizarEtiquetas()
    var
        Etiquetas: Record "Impresion etiquetas";
    begin
        Etiquetas.SetRange(Lote, Lot_No);
        if Etiquetas.FindSet() then begin
            repeat
                Etiquetas.Impresa := false;
                Etiquetas.Modify();
                if Etiquetas.Next() = 0 then
                    exit;
                contador := contador + 1;
            until contador = Cantidad_Etiquetas;
        end
    end;


}

