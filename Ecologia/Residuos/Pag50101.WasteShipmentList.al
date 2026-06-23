page 50101 "Waste Shipment List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Waste Shipment Header";
    CardPageId = "Waste Shipment";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                }
                field("Last modif. date"; "Last modif. date")
                {
                    ApplicationArea = All;
                }
                field("Created by"; "Created by")
                {
                    ApplicationArea = All;
                }
                field("Modify by"; "Modify by")
                {
                    ApplicationArea = All;
                }
                field("Send Date"; "Send Date")
                {
                    ApplicationArea = All;
                }
                field(Vendor; Vendor)
                {
                    ApplicationArea = All;
                }
                field("Vendor Description"; "Vendor Description New")
                {
                    ApplicationArea = All;
                }
                field(Address; "Adress New")
                {
                    ApplicationArea = All;
                }
                field("Shipping Adress"; "Shipping Adress")
                {
                    ApplicationArea = All;
                }
                field("Send it"; "Send it")
                {
                    ApplicationArea = All;
                }
                field(Invoiced; Invoiced)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}