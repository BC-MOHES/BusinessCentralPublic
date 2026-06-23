report 50078 "Production Structure"
{
    // Copyright (Exclusive Rights): COSMO CONSULT Licensing GmbH, Sarnen, Switzerland
    // 
    // :PMW14.00.00.01:2474:1
    //   # Object created
    // 
    // :PMW14.01:2465:1
    //   # Produktionsstrukturart als Überschrift
    // 
    // BOTTLING:PMW15.00:204:1
    //   # Usage of new "Production Structure Type" "Bottling Structure"
    // 
    // #PMW16.00.02:T240 18.11.10 DEMSR.IST
    //   Text Module integration (TMW16.00.01)
    // 
    // #PMW16.00.02:T235 26.11.10 DEMSR.BKR
    //   Integration of Ingredients Mgt. into Prod. Reports
    //   Added DataItems and Sections "Prod. Structure Header Ingred." and "Prod. Structure Line Ingred."
    // 
    // #PMW16.00.03:T501 25.07.11 DEMSR.BKR
    //   If a header does not contain ingredients the lines are not printed
    //   Overall width decreased due to diffent paper sizes
    // 
    // #PMW17.00:T107 14.01.13 DEBIE.NKA
    //   Upgrade to NAV 2013
    // 
    // #PMW17.10.00.02:T101 26.05.14 DEMSR.KHS
    //   Redesign Ingredients
    // 
    // #PMW17.10.00.03:T100 31.07.14 DEMSR.IST - Rebranding
    // 
    // #PMW17.10.01:T514 14.10.14 DEMSR.KHS
    //   Add Starting Date to Header Ingredients
    // 
    // #TMW17.10:T507 05.11.13 DEBIE.NKA
    //   Formats and colors were missing for TMLine
    // #TMW17.10.01:T100 03.06.14 DEMSR.SSZ
    //   #Use Text Set ID's
    // 
    // #MOEHS 161018 Se añade un campo para visializar la cantidad total del ingediente por Lote.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD001_EstructurasProduccion/ProductionStructure.rdl';

    Caption = 'Production Structure';

    dataset
    {
        dataitem("Production Structure Header M"; "Production Structure Header M")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.", Status;
            column(Header_No_; "No.")
            {
                IncludeCaption = true;
            }
            column(Headline; Headline)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(Header___Item_No__; "Item No.")
            {
                IncludeCaption = true;
            }
            column(Variant_Code; "Variant Code")
            {
                IncludeCaption = true;
            }
            column(Variant_Code_Caption; CaptionVariant)
            {

            }
            column(Header__Description; Description)
            {
                IncludeCaption = true;
            }
            column(Header___Description_2_; "Description 2")
            {
            }
            column(Header___Unit_of_Measure_Code_; "Unit of Measure Code")
            {
                IncludeCaption = true;
            }
            column(Header__Status; Status)
            {
                IncludeCaption = true;
            }
            column(Header___Production_BOM_No__; "Production BOM No.")
            {
                IncludeCaption = true;
            }
            column(Header___Production_BOM_Version_Code_; "Production BOM Version Code")
            {
                IncludeCaption = true;
            }
            column(Header___Routing_No__; "Routing No.")
            {
                IncludeCaption = true;
            }
            column(Header___Routing_Version_Code_; "Routing Version Code")
            {
                IncludeCaption = true;
            }
            column(Header___Creation_Date_; "Creation Date")
            {
                IncludeCaption = true;
            }
            column(Header___Last_Date_Modified_; "Last Date Modified")
            {
                IncludeCaption = true;
            }
            column(WithIngred; WithIngredients)
            {
            }
            column(Header_Lot_Size; "Production Structure Header M"."Lot Size")
            {
                IncludeCaption = true;
            }
            dataitem("Production Structure Line M"; "Production Structure Line M")
            {
                DataItemLink = "Document No." = FIELD("No.");
                DataItemLinkReference = "Production Structure Header M";
                DataItemTableView = SORTING("Document No.", "Line No.");
                column(Line_Line_No_; "Line No.")
                {
                }
                column(Line_Type; Type)
                {
                    IncludeCaption = true;
                }
                column(Line__No__; "No.")
                {
                }
                column(Line_Description; Description)
                {
                }
                column(Line_Position; Position)
                {
                    IncludeCaption = true;
                    //OptionCaption = 'Addition Point';
                }
                column(Line__Unit_of_Measure_Code_; "Unit of Measure Code")
                {
                }
                column(Line__Quantity_per_; "Quantity per")
                {
                }
                // column(Line__Share___;"Share %")
                // {
                //     IncludeCaption = true;
                // }
                // column(Line__Setup_Time_;"Setup Time")
                // {
                //     IncludeCaption = true;
                // }
                // column(Line__Setup_Time_Unit_of_Meas__Code_;"Setup Time Unit of Meas. Code")
                // {
                // }
                // column(Line__Run_Time_;"Run Time")
                // {
                // }
                // column(Line__Run_Time_Unit_of_Meas__Code_;"Run Time Unit of Meas. Code")
                // {
                // }
                column(W_CantLot; CantLote)
                {
                }
                column(TxtCantLot; TextCantLot)
                {
                }
                dataitem(TMLine; 2000000026)
                {
                    DataItemTableView = SORTING(Number);
                    // column(TMLine_Text;TempTMLine.Text)
                    // {
                    // }
                    column(TMLine_Number; Number)
                    {
                    }
                    // column(TMLine_Italic;TempTMLine.Italic)
                    // {
                    //     Description = '#TMW17.10:T507';
                    // }
                    // column(TMLine_Bold;TempTMLine.Bold)
                    // {
                    //     Description = '#TMW17.10:T507';
                    // }
                    // column(TMLine_Underline;TempTMLine.Underline)
                    // {
                    //     Description = '#TMW17.10:T507';
                    // }
                    // column(TMLine_Color;TempTMLine.Color)
                    // {
                    //     Description = '#TMW17.10:T507';
                    // }

                    trigger OnAfterGetRecord()
                    begin
                        // >> #PMW16.00.02:T240
                        // IF Number = 1 THEN BEGIN
                        //   TempTMLine.FINDFIRST
                        // END ELSE BEGIN
                        //   TempTMLine.NEXT;
                        // END;
                        // << #PMW16.00.02:T240
                    end;

                    trigger OnPreDataItem()
                    begin
                        // >> #PMW16.00.02:T240
                        IF TestLicPermissionTM THEN BEGIN
                            // >> #TMW17.10.01:T100
                            // TMFunctions.GetTMReportLinesHeader(
                            //   TempTMLine, DATABASE::"Production Structure Line", "Production Structure Line", CurrReport.OBJECTID(FALSE));
                            //TMEngine.GetTextSetForReport(TempTMLine,"Production Structure Line M"."Text Set ID",CurrReport.OBJECTID(FALSE));
                            // << #TMW17.10.01:T100
                            //SETRANGE(Number, 1, TempTMLine.COUNT);
                        END ELSE BEGIN
                            CurrReport.BREAK;
                        END;
                        // << #PMW16.00.02:T240
                    end;
                }


                trigger OnAfterGetRecord()
                begin
                    // >>MOEHS 161018
                    CantLote := "Production Structure Line M"."Quantity per" * "Production Structure Header M"."Lot Size";
                    // <<MOEHS 161018

                end;
            }

            trigger OnAfterGetRecord()
            begin
                CASE "Production Structure Type" OF
                    "Production Structure Type"::"Development Structure":
                        Headline := Text000;
                    "Production Structure Type"::"Re-Bottling Structure":
                        Headline := Text001;
                    "Production Structure Type"::"Manufacturing Structure":
                        Headline := Text002;
                    "Production Structure Type"::"Bottling Structure":
                        Headline := Text003; // BOTTLING:PMW15.00:204:1
                    "Production Structure Type"::"External Work Structure":
                        Headline := Text004;
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Ingredients)
                {
                    Caption = 'Ingredients';
                    field(WithIngredients; WithIngredients)
                    {
                        Caption = 'Print Ingredients';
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
        PageCaption = 'Page';
        Line__Quantity_per_Caption = 'Quantity per';
        UoMCaption = 'Unit of Measure';
        AllocUoMCaption = 'per Unit of Measure Code';
        Line__Run_Time_Caption = 'Run Time';
    }

    var
        Text000: Label 'Development Structure';
        Text001: Label 'Re-Bottling Structure';
        Text002: Label 'Production Structure';
        Text004: Label 'External Work Structure';
        Headline: Text[250];
        Text003: Label 'Bottling Structure';
        FirstLineIngred: Code[20];
        WithIngredients: Boolean;
        "---- TM Variables ----": Integer;
        //TempTMLine: Record 506061 temporary;
        LicPermission: Record 2000000043;
        //TMEngine: Codeunit 5060604;
        OutputNo: Integer;
        CantLote: Decimal;
        TextCantLot: Label 'Total Quantity';
        CaptionVariant: Label 'Variant';

    procedure TestLicPermissionTM(): Boolean
    begin
        // >> #PMW16.00.02:T240
        // IF (LicPermission."Object Type" <> LicPermission."Object Type"::Codeunit) OR
        //    (LicPermission."Object Number" <> CODEUNIT::"Text Module Engine")  // #TMW17.10.01:T100
        // THEN BEGIN
        //   LicPermission.GET(LicPermission."Object Type"::Codeunit, CODEUNIT::"Text Module Engine");  // #TMW17.10.01:T100
        // END;

        IF LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes THEN BEGIN
            EXIT(TRUE);
        END ELSE BEGIN
            EXIT(FALSE);
        END;
        // >> #PMW16.00.02:T240
    end;
}

