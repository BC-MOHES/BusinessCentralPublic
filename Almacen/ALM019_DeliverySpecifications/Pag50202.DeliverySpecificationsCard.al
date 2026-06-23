/// <summary>
/// Page Delivery Specifications Card (ID 50202).
/// </summary>
page 50202 "Delivery Specifications Card"
{

    Caption = 'Delivery Specifications Card';
    PageType = Card;
    SourceTable = "Delivery Specifications";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Spec Number"; Rec."Spec Number")
                {
                    ApplicationArea = All;
                }
                field(Customer; Rec.Customer)
                {
                    ApplicationArea = All;
                }
                field("Customer Description"; Rec."Cust. Description")
                {
                    ApplicationArea = All;
                }
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field("Modification Date"; Rec."Modification Date")
                {
                    ApplicationArea = All;
                }
                field("Last User"; Rec."Last User")
                {
                    ApplicationArea = All;
                }
            }
            group(Requirements)
            {
                field(Quality; Rec.Quality)
                {
                    ApplicationArea = All;
                }
                field("Quality Filter"; Rec."Quality Filter")
                {
                    ApplicationArea = All;
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                }
                field(Pharmacopoeia; Rec.Pharmacopeia)
                {
                    ApplicationArea = All;
                }
                field("Sent by"; Rec."Sent by")
                {
                    ApplicationArea = All;
                }
                field(Package; Rec.Package)
                {
                    ApplicationArea = All;
                }
                field("Package Description"; Rec."Package Description")
                {
                    ApplicationArea = All;
                }
                field(Pallet; Rec.Pallet)
                {
                    ApplicationArea = All;
                }
                field("Pallet Description"; Rec."Pallet Description")
                {
                    ApplicationArea = All;
                }
                field(Country; Rec.Country)
                {
                    ApplicationArea = All;
                }


            }
            group("Lines Specifications")
            {
                part(Lines; "Delivery Especifications Lines")
                {
                    ApplicationArea = all;
                    SubPageView = SORTING("Spec N.") ORDER(Ascending);
                    SubPageLink = "Spec N." = FIELD("Spec Number");
                }
            }
            group(Logistics)
            {
                field("Logistics Req."; Rec."Logistics Req")
                {
                    ApplicationArea = All;
                }
                field("Warehose Req."; Rec."Warehouse Req")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        WLR: Text;
        WCR: Text;
        Fieldeitable: Boolean;


}
