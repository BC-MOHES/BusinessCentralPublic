/// <summary>
/// Report SEVESO Report (ID 50041).
/// </summary>
report 50041 "SEVESO Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Ecologia/MA003 - SEVESO/SEVESOReport.rdl';
    Caption = 'SEVESO Report';

    dataset
    {
        dataitem(Item; Item)
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(I_COD; Item."No.")
            {
                IncludeCaption = true;
            }
            column(I_DES; Item.Description)
            {
                IncludeCaption = true;
            }
            column(I_CAS; Item."Nº CAS")
            {
                IncludeCaption = true;
            }
            column(I_INV; Item."Seveso Inventory New")
            {
                IncludeCaption = true;
            }
            column(I_FAC; "Factor New")
            {
            }
            column(I_SubT; SubtotKG)
            {
            }
            dataitem("Item Seveso"; "Item Seveso")
            {
                DataItemLink = Item = FIELD("No.");
                PrintOnlyIfDetail = true;
                RequestFilterFields = "Seveso Code";
                column(IS_COD; "Item Seveso"."Seveso Code")
                {
                    IncludeCaption = true;
                }
                column(IS_LOW; "Item Seveso"."Lower Th")
                {
                    IncludeCaption = true;
                }
                column(IS_UPP; "Item Seveso"."Upper Th")
                {
                    IncludeCaption = true;
                }
                column(IS_TLOW; TotalLow)
                {
                }
                column(IS_TUPP; TotalUpp)
                {
                }
                dataitem("Seveso Category"; "Seveso Category")
                {
                    DataItemLink = Code = FIELD("Seveso Code");
                    column(SC_GRO; "Seveso Category".Groups)
                    {
                        IncludeCaption = true;
                    }
                    column(GRUPO_T; GRUPO)
                    {
                    }
                    column(TAU; TotalAupp)
                    {
                    }
                    column(TBU; TotalBupp)
                    {
                    }
                    column(TCU; TotalCupp)
                    {
                    }
                    column(TDU; TotalDupp)
                    {
                    }
                    column(TAL; TotalAlow)
                    {
                    }
                    column(TBL; TotalBlow)
                    {
                    }
                    column(TCL; TotalClow)
                    {
                    }
                    column(TDL; TotalDlow)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin
                        GRUPO := FORMAT("Seveso Category".Groups);

                        IF GRUPO = 'SALUD' THEN BEGIN
                            TotalAupp := TotalAupp + TotalUpp;
                            TotalAlow := TotalAlow + TotalLow
                        END;
                        IF "Seveso Category".Groups = "Seveso Category".Groups::SALUD THEN BEGIN
                            TotalAupp := TotalAupp + TotalUpp;
                            TotalAlow := TotalAlow + TotalLow
                        END;
                    end;

                    trigger OnPostDataItem()
                    begin
                        IF "Seveso Category".Groups = "Seveso Category".Groups::SALUD THEN BEGIN
                            TotalAupp := TotalAupp + TotalUpp;
                            TotalAlow := TotalAlow + TotalLow
                        END;



                        CASE "Seveso Category".Groups OF
                            "Seveso Category".Groups::SALUD:
                                BEGIN
                                    //        TotalAupp := TotalAupp + TotalUpp;
                                    //        TotalAlow := TotalAlow + TotalLow;
                                    TotalAupp := 10;
                                    TotalAlow := 20;
                                END;
                            "Seveso Category".Groups::FISICOS:
                                BEGIN
                                    TotalBupp := TotalBupp + TotalUpp;
                                    TotalBlow := TotalBlow + TotalLow;
                                END;
                            "Seveso Category".Groups::MEDIOAMBIENTE:
                                BEGIN
                                    TotalCupp := TotalCupp + TotalUpp;
                                    TotalClow := TotalClow + TotalLow;
                                END;
                            "Seveso Category".Groups::OTROS:
                                BEGIN
                                    TotalDupp := TotalDupp + TotalUpp;
                                    TotalDlow := TotalDlow + TotalLow;
                                END;
                        END;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    "Item Seveso".CALCFIELDS("Lower Th");
                    "Item Seveso".CALCFIELDS("Upper Th");
                    TotalLow := 0;
                    TotalUpp := 0;

                    IF "Item Seveso"."Lower Th" <> 0 THEN
                        TotalLow := (SubtotKG / 1000) / "Item Seveso"."Lower Th";
                    IF "Item Seveso"."Upper Th" <> 0 THEN
                        TotalUpp := (SubtotKG / 1000) / "Item Seveso"."Upper Th";

                end;
            }

            trigger OnAfterGetRecord()
            begin
                SubtotKG := 0;
                "Factor New" := 0;
                Item.CALCFIELDS("Seveso Inventory New");
                IF UM.GET(Item."No.", 'KG') THEN BEGIN
                    "Factor New" := UM."Qty. per Unit of Measure";
                    IF "Factor New" <> 0 THEN begin
                        SubtotKG := Item."Seveso Inventory New" / "Factor New";
                    end;
                END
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

    trigger OnInitReport()
    begin
        TotalAupp := 0;
        TotalBupp := 0;
        TotalCupp := 0;
        TotalDupp := 0;
        TotalAlow := 0;
        TotalBlow := 0;
        TotalClow := 0;
        TotalDlow := 0;
    end;

    var
        UM: Record "Item Unit of Measure";
        TotalLow: Decimal;
        TotalUpp: Decimal;
        TotalAupp: Decimal;
        TotalBupp: Decimal;
        TotalCupp: Decimal;
        TotalDupp: Decimal;
        Factor: Decimal;
        SubtotKG: Decimal;
        TotalAlow: Decimal;
        TotalBlow: Decimal;
        TotalClow: Decimal;
        TotalDlow: Decimal;
        GRUPO: Text[15];
}

