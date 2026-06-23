report 50067 "Warehouse Stock Detail List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Ventas/VEN002_Reports/WarehouseStockDetailListExtra.rdl';
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Warehouse Stock Detail List';

    dataset
    {
        dataitem("Inventory Overview"; "Inventory Overview")
        {
            DataItemTableView = SORTING("Item No.", "Variant Code", "Lot No.", "Serial No.", "Location Code", "Bin Code")
                                ORDER(Ascending)
                                WHERE(ItemQuantity = FILTER(<> 0));
            RequestFilterFields = "Item No.", "Status New", "Location Code";
            column(CompanyName; COMPANYNAME)
            {
            }
            column(IO_Ent; "Inventory Overview"."Entry No.")
            {
                IncludeCaption = true;
            }
            column(IO_No; "Inventory Overview"."Item No.")
            {
                IncludeCaption = true;
            }
            column(IO_Desc; "Inventory Overview"."Item Description")
            {
                IncludeCaption = true;
            }
            column(IO_Quan; "Inventory Overview".ItemQuantity)
            {
                IncludeCaption = true;
            }
            // column(IO_QuanB; "Inventory Overview"."Quantity (Base)")
            // {
            //     IncludeCaption = true;
            // }
            column(IO_Um; UMB)
            {
            }
            column(IO_Var; "Inventory Overview"."Variant Code")
            {
                IncludeCaption = true;
            }
            column(IO_Lot; "Inventory Overview"."Lot No.")
            {
                IncludeCaption = true;
            }
            column(IO_Stat; "Inventory Overview"."Status Description")
            {
                IncludeCaption = true;
            }
            column(IO_EDate; "Inventory Overview"."Fecha creacion lote New")
            {
                IncludeCaption = true;
            }
            column(IO_RetDat; "Inventory Overview"."Fecha retest New")
            {
                IncludeCaption = true;
            }
            column(IO_ExpDat; "Inventory Overview"."Expiration Date")
            {
                IncludeCaption = true;
            }
            column(IO_Alm; "Inventory Overview"."Location Code")
            {
                IncludeCaption = true;
            }
            column(Fabri; NomFab)
            {
            }
            column(Coef; Factor)
            {
            }
            column(UNI_Conv; SubtotKG)
            {
            }
            column(Comment_T; LotCom)
            {
            }

            trigger OnAfterGetRecord()
            begin

                //NomFab := "Inventory Overview"."Item No.";

                IF RecItem.GET("Inventory Overview"."Item No.") THEN
                    UMB := RecItem."Base Unit of Measure";

                IF UM.GET("Inventory Overview"."Item No.", 'KG') THEN BEGIN
                    Factor := UM."Qty. per Unit of Measure";
                    SubtotKG := "Inventory Overview".ItemQuantity / Factor
                END;

                IF InfLot.GET("Inventory Overview"."Item No.", "Inventory Overview"."Variant Code", "Inventory Overview"."Lot No.") THEN BEGIN
                    LotCom := InfLot.Description;
                    NomFab := '';
                    IF RecManufacturerMOEHS.GET(InfLot."Manufacturer Code") THEN
                        NomFab := RecManufacturerMOEHS.Name
                END;

                RecMProd.RESET;
                RecMProd.SETRANGE(RecMProd."Entry Type", RecMProd."Entry Type"::Purchase);
                RecMProd.SETRANGE(RecMProd."Item No.", "Inventory Overview"."Item No.");
                RecMProd.SETRANGE(RecMProd."Lot No.", "Inventory Overview"."Lot No.");

                // MESSAGE('Encontrado',"Inventory Overview"."Item No.","Inventory Overview"."Lot No.");// ,RecMProd."Item No.",RecMProd."Lot No.",RecMProd."Entry Type");
                //   IF RecMProd.FINDSET THEN BEGIN
                //        NomFab:= RecMProd."Document No.";
                //        RecLAlb.RESET;
                //        RecLAlb.SETRANGE(RecLAlb."Document No.",RecMProd."Document No.");
                //        RecLAlb.SETRANGE(RecLAlb.Type,RecLAlb.Type::Item);
                //        IF RecMProd.FINDSET THEN
                //           NomFab:= RecLAlb."Document No.";
                //   END;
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

        trigger OnOpenPage()
        begin

            //"Inventory Overview".SetFilter("Item No.", '=%1', ItemNo);
        end;
    }



    labels
    {
    }

    var
        RecMProd: Record 32;
        RecLAlb: Record 121;
        NdocMov: Code[20];
        NomFab: Text[50];
        StockKG: Decimal;
        FProd: Record 5404;
        UM: Record 5404;
        Factor: Decimal;
        SubtotKG: Decimal;
        InfLot: Record 6505;
        LotCom: Text[100];
        RecItem: Record 27;
        UMB: Code[10];
        RecContact: Record 5050;
        RecManufacturerMOEHS: Record 50004;
        NCont: Code[20];

        ItemNo: Code[20];

    procedure SetParameters(recordId: Code[20])
    begin
        ItemNo := recordId;
    end;
}

