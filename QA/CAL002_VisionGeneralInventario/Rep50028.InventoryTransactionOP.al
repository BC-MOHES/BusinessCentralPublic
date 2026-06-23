report 50028 "Inventory - Transaction OP"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/QA/CAL002_VisionGeneralInventario/InventoryTransactionOP.rdl';
    Caption = 'Inventory - Transaction Details';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem(Item; 27)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", Description, "Assembly BOM", "Inventory Posting Group", "Shelf No.", "Statistics Group", "Date Filter";
            column(PeriodItemDateFilter; STRSUBSTNO(Text000, ItemDateFilter))
            {
            }
            column(CompanyName; COMPANYNAME)
            {
            }
            column(TableCaptionItemFilter; STRSUBSTNO('%1: %2', TABLECAPTION, ItemFilter))
            {
            }
            column(ItemFilter; ItemFilter)
            {
            }
            column(No_Item; "No.")
            {
            }
            column(BaseUM; Item."Base Unit of Measure")
            {
            }
            column(InventoryTransDetailCaption; InventoryTransDetailCaptionLbl)
            {
            }
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(ItemLedgEntryPostDateCaption; ItemLedgEntryPostDateCaptionLbl)
            {
            }
            column(ItemLedgEntryEntryTypCaption; ItemLedgEntryEntryTypCaptionLbl)
            {
            }
            column(IncreasesQtyCaption; IncreasesQtyCaptionLbl)
            {
            }
            column(DecreasesQtyCaption; DecreasesQtyCaptionLbl)
            {
            }
            column(ItemOnHandCaption; ItemOnHandCaptionLbl)
            {
            }
            dataitem(PageCounter; 2000000026)
            {
                DataItemTableView = SORTING(Number)
                                    WHERE(Number = CONST(1));
                PrintOnlyIfDetail = true;
                column(Description_Item; Item.Description)
                {
                }
                column(StartOnHand; StartOnHand)
                {
                    DecimalPlaces = 0 : 5;
                }
                column(RecordNo; RecordNo)
                {
                }
                dataitem("Item Ledger Entry"; 32)
                {
                    DataItemLink = "Item No." = FIELD("No."),
                                   "Variant Code" = FIELD("Variant Filter"),
                                   "Posting Date" = FIELD("Date Filter"),
                                   "Location Code" = FIELD("Location Filter"),
                                   "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                                   "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter");
                    DataItemLinkReference = Item;
                    DataItemTableView = SORTING("Item No.", "Posting Date")
                                        ORDER(Ascending);
                    PrintOnlyIfDetail = false;
                    RequestFilterFields = "Entry Type";
                    column(StartOnHandQuantity; StartOnHand + Quantity)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(PostingDate_ItemLedgEntry; FORMAT("Posting Date"))
                    {
                    }
                    column(EntryType_ItemLedgEntry; "Entry Type")
                    {
                    }
                    column(BatchN; "Item Ledger Entry"."Lot No.")
                    {
                    }
                    column(DocumentNo_PItemLedgEntry; "Document No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Description_ItemLedgEntry; Description)
                    {
                        IncludeCaption = true;
                    }
                    column(IncreasesQty; IncreasesQty)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(DecreasesQty; DecreasesQty)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(ItemOnHand; ItemOnHand)
                    {
                        DecimalPlaces = 0 : 5;
                    }
                    column(BatchCaptionLbl; LoteCaptionLbl)
                    {
                    }
                    column(EntryNo_ItemLedgerEntry; "Entry No.")
                    {
                        IncludeCaption = true;
                    }
                    column(Quantity_ItemLedgerEntry; Quantity)
                    {
                    }
                    column(UnitofMesure; "Item Ledger Entry"."Unit of Measure Code")
                    {
                    }
                    column(NProdOPCap; NProdOP)
                    {
                    }
                    column(DescProdOPCap; DescProdOP)
                    {
                    }
                    column(DescAlProdOPCap; DescAlProdOP)
                    {
                    }
                    column(CodProdOPCap; CodProcMovOP)
                    {
                    }
                    column(WLoteOP; LoteOP)
                    {
                    }
                    column(ItemDescriptionControl32; Item.Description)
                    {
                    }
                    column(ContinuedCaption; ContinuedCaptionLbl)
                    {
                    }
                    column(FactConv; "Item Ledger Entry"."Qty. per Unit of Measure")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        ItemOnHand := ItemOnHand + Quantity;
                        IF Quantity > 0 THEN
                            IncreasesQty := Quantity
                        ELSE
                            DecreasesQty := ABS(Quantity);

                        // <XGG MOEHS
                        NProdOP := '';
                        DescProdOP := '';
                        DescAlProdOP := '';
                        CodProcMovOP := '';

                        //IF ("Item Ledger Entry"."Entry Type") = ("Item Ledger Entry"."Entry Type" :: Consumption) THEN
                        //   CodProcMovOP := 'LEIDO 2';

                        IF OrdProd.GET(OrdProd.Status::Released, "Item Ledger Entry"."Document No.") OR OrdProd.GET(OrdProd.Status::Finished, "Item Ledger Entry"."Document No.") THEN BEGIN
                            NProdOP := OrdProd."No.";
                            DescProdOP := OrdProd.Description;
                            DescAlProdOP := OrdProd."Search Description";
                            CodProcMovOP := OrdProd."Source No.";
                            LoteOP := OrdProd."Lot No.";
                        END ELSE
                            CodProcMovOP := '';

                        // >XGG MOEHS
                    end;

                    trigger OnPreDataItem()
                    begin
                        CurrReport.CREATETOTALS(Quantity, IncreasesQty, DecreasesQty);
                    end;
                }
            }

            trigger OnAfterGetRecord()
            begin
                StartOnHand := 0;
                IF ItemDateFilter <> '' THEN
                    IF GETRANGEMIN("Date Filter") > 00000101D THEN BEGIN
                        SETRANGE("Date Filter", 0D, GETRANGEMIN("Date Filter") - 1);
                        CALCFIELDS("Net Change");
                        StartOnHand := "Net Change";
                        SETFILTER("Date Filter", ItemDateFilter);
                    END;
                ItemOnHand := StartOnHand;

                IF PrintOnlyOnePerPage THEN
                    RecordNo := RecordNo + 1;
            end;

            trigger OnPreDataItem()
            begin
                CurrReport.NEWPAGEPERRECORD := PrintOnlyOnePerPage;
                RecordNo := 1;
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(PrintOnlyOnePerPage; PrintOnlyOnePerPage)
                    {
                        Caption = 'New Page per Item';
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
        ItemFilter := Item.GETFILTERS;
        ItemDateFilter := Item.GETFILTER("Date Filter");
    end;

    var
        Text000: Label 'Period: %1';
        OrdProd: Record 5405;
        ItemFilter: Text[250];
        ItemDateFilter: Text[30];
        ItemOnHand: Decimal;
        StartOnHand: Decimal;
        IncreasesQty: Decimal;
        DecreasesQty: Decimal;
        PrintOnlyOnePerPage: Boolean;
        RecordNo: Integer;
        InventoryTransDetailCaptionLbl: Label 'Inventory - Transaction Detail';
        CurrReportPageNoCaptionLbl: Label 'Page';
        ItemLedgEntryPostDateCaptionLbl: Label 'Posting Date';
        ItemLedgEntryEntryTypCaptionLbl: Label 'Entry Type';
        IncreasesQtyCaptionLbl: Label 'Increases';
        DecreasesQtyCaptionLbl: Label 'Decreases';
        ItemOnHandCaptionLbl: Label 'Inventory';
        ContinuedCaptionLbl: Label 'Continued';
        LoteCaptionLbl: Label 'Batch';
        NProdOP: Code[20];
        DescProdOP: Text[50];
        DescAlProdOP: Code[50];
        CodProcMovOP: Code[20];
        EstadoOP: Option Lanzada,Terminada;
        ConsumoOP: Option Consumo;
        LoteOP: Code[20];

    procedure InitializeRequest(NewPrintOnlyOnePerPage: Boolean)
    begin
        PrintOnlyOnePerPage := NewPrintOnlyOnePerPage;
    end;
}

