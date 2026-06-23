page 50099 "Etiquetas QR"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Etiquetas QR";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No. impresion"; "No. impresion")
                {
                    ApplicationArea = All;
                }
                field(Direccion_QR; Direccion_QR)
                {
                    ApplicationArea = All;
                }
                field(Producto_QR; Producto_QR)
                {
                    ApplicationArea = All;
                }
                field(Batch_QR; Batch_QR)
                {
                    ApplicationArea = All;
                }
                field(ChemicalName_QR; ChemicalName_QR)
                {
                    ApplicationArea = All;
                }
                field(NCAS_QR; NCAS_QR)
                {
                    ApplicationArea = All;
                }
                field(BatchSize_QR; BatchSize_QR)
                {
                    ApplicationArea = All;
                }
                field(ManufDate_QR; ManufDate_QR)
                {
                    ApplicationArea = All;
                }
                field(ExpDate_QR; ExpDate_QR)
                {
                    ApplicationArea = All;
                }
                field(NDrums_QR; NDrums_QR)
                {
                    ApplicationArea = All;
                }
                field(TotalDrums_QR; TotalDrums_QR)
                {
                    ApplicationArea = All;
                }
                field(Pesos_QR; Pesos_QR)
                {
                    ApplicationArea = All;
                }
                field(DrumNumber_QR; DrumNumber_QR)
                {
                    ApplicationArea = All;
                }
                field(GTIN_QR; GTIN_QR)
                {
                    ApplicationArea = All;
                }
                field(SSCC_QR; SSCC_QR)
                {
                    ApplicationArea = All;
                }
                field("No. etiqueta"; "No. etiqueta")
                {
                    ApplicationArea = All;
                }
                field("No. producto"; "No. producto")
                {
                    ApplicationArea = All;
                }
                field(Lote; Lote)
                {
                    ApplicationArea = All;
                }
                field(Descripcion; Descripcion)
                {
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    ApplicationArea = All;
                }
                field(Empresa; Empresa)
                {
                    ApplicationArea = All;
                }
                field("Dirección empresa"; "Dirección empresa")
                {
                    ApplicationArea = All;
                }
                field(Destino; Destino)
                {
                    ApplicationArea = All;
                }
                field("Dirección envío"; "Dirección envío")
                {
                    ApplicationArea = All;
                }
                field("Total etiquetas"; "Total etiquetas")
                {
                    ApplicationArea = All;
                }
                field("Client Remarks"; "Client Remarks")
                {
                    ApplicationArea = All;
                }
                field("Lab Comments"; "Lab Comments")
                {
                    ApplicationArea = All;
                }
                field(NPedido; NPedido)
                {
                    ApplicationArea = All;
                }
                field(Formato; Formato)
                {
                    ApplicationArea = All;
                }
                field(Impresa; Impresa)
                {
                    ApplicationArea = All;
                }
                field(URL; URL)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Cambio estado impresa")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    ImprEtiquetas: Record "Etiquetas QR";
                begin
                    CurrPage.SetSelectionFilter(ImprEtiquetas);

                    IF ImprEtiquetas.FINDSET THEN BEGIN
                        repeat
                            if ImprEtiquetas.Impresa = true then
                                ImprEtiquetas.Impresa := false
                            else
                                ImprEtiquetas.Impresa := true;
                            ImprEtiquetas.Modify();
                        until ImprEtiquetas.Next() = 0;
                    end;
                end;
            }
        }
    }

    procedure GetSelectedIDs(): List of [Integer]
    var
        RecSelected: Record "Etiquetas QR";
        Result: List of [Integer];
    begin
        CurrPage.SetSelectionFilter(RecSelected);

        if RecSelected.FindSet() then
            repeat
                Result.Add(RecSelected."No. impresion"); // ← tu campo clave aquí
            until RecSelected.Next() = 0;

        exit(Result);
    end;
}