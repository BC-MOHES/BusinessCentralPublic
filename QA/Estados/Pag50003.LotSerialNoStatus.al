page 50003 "Lot-/ Serial No. Status"
{

    Caption = 'Lot-/Serial No. Status';
    //DelayedInsert = true;
    PageType = List;
    SourceTable = "Lot-/ Serial No. Status";
    CardPageId = "Lot-/ Serial No. Status Card";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Code; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Status Type"; "Status Type")
                {
                    BlankZero = true;
                    ShowMandatory = true;
                    ApplicationArea = All;
                }
                field("Pick - Sales"; "Pick - Sales")
                {
                    ApplicationArea = All;
                }
                field("Pick - Manufacturing"; "Pick - Manufacturing")
                {
                    ApplicationArea = All;
                }
                field("Pick - Transfer"; "Pick - Transfer")
                {
                    ApplicationArea = All;
                }
                field("Customer Filter"; "Customer Filter")
                {
                    ApplicationArea = All;
                }
                field("Customer Group Filter"; "Customer Group Filter")
                {
                    ApplicationArea = All;
                }
                field("Country Filter"; "Country Filter")
                {
                    ApplicationArea = All;
                }
                field("Consumo Manufacturing"; "Consumo Manufacturing")
                {
                    ApplicationArea = All;
                }
                field("Color Code"; "Color Code")
                {
                    ApplicationArea = All;
                }
            }
        }

    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.EDITABLE(NOT CurrPage.LOOKUPMODE);
    end;
}

