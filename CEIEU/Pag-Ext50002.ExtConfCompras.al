pageextension 50002 "ExtConfCompras" extends "Purchases & Payables Setup"
{
    layout
    {
        addlast("Number Series")
        {
            field("Proposal Nos."; "Proposal Nos.")
            {
                ToolTip = 'Proposal Nos';
                ApplicationArea = All;
            }
            field("Contract Nos."; "Contract Nos.")
            {
                ToolTip = 'Contract Nos';
                ApplicationArea = All;
            }
            field("Nº serie Fabricante MOEHS New"; "Nº serie Fabricante MOEHS New")
            {
                ToolTip = 'Serial No. Manufacturer MOEHS';
                ApplicationArea = All;
            }

        }

        addlast(General)
        {
            //Q15964    
            field("Shipping Document Category"; "Shipping Document Category")
            {
                ToolTip = 'Shipping Document Category';
                ApplicationArea = All;
            }
            field("Delivery Req. Spanish"; "Delivery Req. Spanish")
            {
                ToolTip = 'Delivery Requeriments Spanish';
                ApplicationArea = All;
            }
            field("Delivery Req. English"; "Delivery Req. English")
            {
                ToolTip = 'Delivery Requeriments English';
                ApplicationArea = All;
            }

            // field("Delivery requirements Path"; "Delivery requirements Path")
            // {
            //     ToolTip = 'Delivery requirements Path';
            //     ApplicationArea = All;
            // }
            // field("Temporary Folder for Printing"; "Temporary Folder for Printing")
            // {
            //     ToolTip = 'Temporary Folder for Printing';
            //     ApplicationArea = All;
            // }
        }
    }

}
