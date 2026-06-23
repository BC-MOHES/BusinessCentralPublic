page 50032 "MostrarSalidaProduccion"
{
    PageType = StandardDialog;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Registro pesadas producción";
    Caption = 'Show production output';

    layout
    {
        area(Content)
        {
            repeater("Lista De Pesadas")
            {
                field("Num.Pesada"; "Nº Pesada")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Num.OP"; "Nº OP")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Num.Tambor"; "Nº Tambor")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Descripcion"; "Descripción")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Lote"; Lote)
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Empresa"; Empresa)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Peso Tara"; "Peso Tara")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Peso Neto"; "Peso Neto")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }

            group(Control30)
            {
                ShowCaption = false;
                fixed(Control1901776101)
                {
                    ShowCaption = false;
                    group("Peso Neto Total")
                    {
                        //Caption = 'Peso Neto Total';
                        field(dcTotalPesoNeto; dcTotalPesoNeto)
                        {
                            ApplicationArea = All;
                            AutoFormatType = 1;
                            Caption = 'Total Net Weight';
                            Editable = false;
                            Visible = true;
                        }
                    }
                }
            }

        }

    }


    trigger OnOpenPage()
    var
        recordRegPesadas: Record "Registro pesadas producción";
    begin
        Rec.Reset();

        if strOrdenProduccion <> '' then begin
            if (blnFiltrarPorRTs) then
                Rec.SetFilter(Lote, 'RT*')
            else
                Rec.SetFilter(Lote, '<>%1', 'RT*');
            Rec.SetFilter("Nº OP", '%1', strOrdenProduccion);
        end;


        IF Rec.FINDSET THEN begin
            repeat
                dcTotalPesoNeto := dcTotalPesoNeto + Rec."Peso Neto";
            until Rec.Next() = 0;
        end;
        //CurrPage.SetSelectionFilter(Rec);

    end;

    var
        strOrdenProduccion: Code[20];
        blnFiltrarPorRTs: Boolean;
        dcTotalPesoNeto: Decimal;
        intnumeroRegistros: Integer;


    /// <summary>
    /// SetFilters.
    /// </summary>
    /// <param name="strOP">Code[20].</param>
    /// <param name="blnFiltrarRTs">Boolean.</param>
    procedure SetFilters(strOP: Code[20]; blnFiltrarRTs: Boolean)
    begin
        strOrdenProduccion := strOP;
        blnFiltrarPorRTs := blnFiltrarRTs;
    end;

    /// <summary>
    /// GetTotalNetWeight.
    /// </summary>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetTotalNetWeight(): Decimal
    begin
        exit(dcTotalPesoNeto);
    end;

}