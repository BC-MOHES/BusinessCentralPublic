/// <summary>
/// Page Delivery Specifications List (ID 50201).
/// </summary>
page 50201 "Delivery Specifications List"
{

    ApplicationArea = All;
    Caption = 'Delivery Specifications List';
    PageType = List;
    SourceTable = "Delivery Specifications";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field("Customer Description"; Rec."Cust. Description")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                }
                field("Last User"; Rec."Last User")
                {
                    ApplicationArea = All;
                }
                field("Logistics Req."; Rec."Logistics Req")
                {
                    ApplicationArea = All;
                }
                field("Modification Date"; Rec."Modification Date")
                {
                    ApplicationArea = All;
                }
                field("Package Description"; Rec."Package Description")
                {
                    ApplicationArea = All;
                }
                field("Pallet Description"; Rec."Pallet Description")
                {
                    ApplicationArea = All;
                }
                field("Quality Filter"; Rec."Quality Filter")
                {
                    ApplicationArea = All;
                }
                field("Sent by"; Rec."Sent by")
                {
                    ApplicationArea = All;
                }
                field("Spec Number"; Rec."Spec Number")
                {
                    ApplicationArea = All;
                }
                field("Warehose Req."; Rec."Warehouse Req")
                {
                    ApplicationArea = All;
                }
                field(Country; Rec.Country)
                {
                    ApplicationArea = All;
                }
                field(Customer; Rec.Customer)
                {
                    ApplicationArea = All;
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                }
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                }
                field(Package; Rec.Package)
                {
                    ApplicationArea = All;
                }
                field(Pallet; Rec.Pallet)
                {
                    ApplicationArea = All;
                }
                field(Pharmacopoeia; Rec.Pharmacopeia)
                {
                    ApplicationArea = All;
                }
                field(Quality; Rec.Quality)
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}
