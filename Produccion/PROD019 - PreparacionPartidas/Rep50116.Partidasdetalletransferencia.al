report 50116 "Partidas detalle transferencia"
{
    // //>> ASB131015
    // MOEHS, punto 2 del documento SESIONES 23 y 24 Sept.
    //    - Filtar por variable NumDoc si lleva valor
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD019 - PreparacionPartidas/PartidasDetalleTransferencia.rdl';

    Caption = 'Transfer detail picking';

    dataset
    {
        dataitem("Item Journal Batch"; 233)
        {
            DataItemTableView = SORTING("Journal Template Name", Name);
            RequestFilterFields = "Journal Template Name", Name;
            column(Item_Journal_Batch_Journal_Template_Name; "Journal Template Name")
            {
            }
            column(Item_Journal_Batch_Name; Name)
            {
            }
            column(CompanyInfo2Picture; CompanyInfo2.Picture)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(OP; NumDoc)
            {
            }
            column(Titulo; Inventory_Posting___TestCaptionLbl)
            {
            }
            dataitem("Item Journal Line"; 83)
            {
                DataItemLink = "Journal Template Name" = FIELD("Journal Template Name"),
                               "Journal Batch Name" = FIELD(Name);
                DataItemTableView = SORTING("Journal Template Name", "Journal Batch Name", "Line No.");
                RequestFilterFields = "Posting Date";
                column(Item_Journal_Line__Posting_Date_; FORMAT("Posting Date"))
                {
                }
                column(Item_Journal_Line__Entry_Type_; "Entry Type")
                {
                }
                column(Item_Journal_Line__Item_No__; "Item No.")
                {
                }
                column(Item_Journal_Line_Description; Description)
                {
                }
                column(Item_Journal_Line_Quantity; Quantity)
                {
                }
                column(ExpirationDate_valor; FORMAT("Expiration Date"))
                {
                }
                column(Location_valor; "Location Code")
                {
                }
                column(CantOP_valor; "Cantidad en OP")
                {
                }
                column(UnidMed_valor; "Unit of Measure Code")
                {
                }
                column(NOP; "Item Journal Line"."Prod. Order No.")
                {
                }
                column(Posicion; "Item Journal Line".Position)
                {
                }
                column(Envases; Envases)
                {
                }
                column(NumLote_valor; "Item Journal Line"."Num Lote")
                {
                }
                column(Variante; "Item Journal Line"."Variant Code")
                {
                }
                column(CantidadTotalOP; CantidadTotalOP)
                {
                }

                trigger OnAfterGetRecord()
                var
                    ItemJnlLine2: Record 83;
                    ItemJnlLine3: Record 83;
                    ItemJnlLine4: Record 83;
                    InvtPeriodEndDate: Date;
                    QtyToPostBase: Decimal;
                    Variante: Record 5401;
                begin
                    Envases := 0;
                    IF "Variant Code" <> '' THEN BEGIN
                        IF Variante.GET("Item No.", "Variant Code") THEN BEGIN
                            IF Variante."Cdad. por envase" <> 0 THEN
                                Envases := ROUND("Item Journal Line".Quantity / Variante."Cdad. por envase", 1, '>');
                        END;
                    END;

                    Contador += 1;
                    IF Contador = 1 THEN
                        CantidadTotalOP := "Cantidad en OP"
                    ELSE BEGIN
                        IF NumOP <> "Prod. Order No." THEN
                            CantidadTotalOP += "Cantidad en OP"
                    END;
                    NumOP := "Prod. Order No."
                end;

                trigger OnPreDataItem()
                begin
                    SETRANGE("Item Journal Line"."Nº partida", NumDoc);
                    SETRANGE("Item Journal Line"."Item No.", ItemNo);
                    Contador := 0
                end;
            }
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NumDoc; NumDoc)
                    {
                        ApplicationArea = All;
                        Caption = 'NumDoc';
                    }
                    field(ItemNo; ItemNo)
                    {
                        ApplicationArea = All;
                        Caption = 'ItemNo';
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

    trigger OnPreReport()
    begin
        ItemJnlLineFilter := "Item Journal Line".GETFILTERS;

        CompanyInfo2.GET;
        CompanyInfo2.CALCFIELDS(Picture);
    end;

    var
        Inventory_Posting___TestCaptionLbl: Label 'Consumption Journal';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Item_Journal_Line__Posting_Date_CaptionLbl: Label 'Posting Date';
        Item_Journal_Line__Entry_Type_CaptionLbl: Label 'Entry Type';
        CostAmountCaptionLbl: Label 'Cost Amount';
        TotalAmountCaptionLbl: Label 'Total';
        DimensionsCaptionLbl: Label 'Dimensions';
        ErrorText_Number_CaptionLbl: Label 'Warning!';
        NumDoc: Code[20];
        OrderProd: Record 5405;
        OrderProdLin: Record 5406;
        OrdenProduccion: Label 'PRODUCTION ORDER NO.';
        CodProducto: Label 'ITEM CODE:';
        Descrip: Label 'DESCRIPTION';
        Cant: Label 'QUANTITY';
        TItem: Record 27;
        ItemNo: Code[20];
        CompanyInfo2: Record 79;
        ItemJnlLineFilter: Text;
        Envases: Integer;
        CantidadTotalOP: Decimal;
        Contador: Integer;
        NumOP: Code[20];

    procedure GetDocument(Nodocument: Code[20])
    begin
        //>> ASB131015
        NumDoc := Nodocument;
        //<< ASB131015
    end;

    procedure GetItem(codItem: Code[20])
    begin
        //>> ASB131015
        ItemNo := codItem;
        //<< ASB131015
    end;
}

