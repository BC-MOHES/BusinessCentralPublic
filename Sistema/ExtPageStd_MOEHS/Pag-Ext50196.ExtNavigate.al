pageextension 50196 "ExtNavigate" extends Navigate
{
    layout
    {

    }

    actions
    {
        addlast(processing)
        {
            // action("Print MOEHS")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'Print MOEHS';
            //     Ellipsis = true;
            //     //Enabled = PrintEnable;
            //     Image = Print;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     PromotedOnly = true;

            //     trigger OnAction()
            //     var
            //         ItemTrackingNavigate: Report "Item Tracking Navigate";
            //         DocumentEntries: Report 50073;
            //     begin

            //         DocumentEntries.TransferDocEntries(Rec);
            //         DocumentEntries.TransferFilters(DocNoFilter, PostingDateFilter);
            //         DocumentEntries.Run();

            //     end;
            // }
            action("Print MOEHS FAST")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Print MOEHS - FAST VERSION';
                Ellipsis = true;
                //Enabled = PrintEnable;
                Image = Print;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    ItemTrackingNavigate: Report "Item Tracking Navigate";
                    DocumentEntries: Report 50075;
                begin

                    DocumentEntries.TransferDocEntries(Rec);
                    DocumentEntries.TransferFilters(DocNoFilter, PostingDateFilter);
                    DocumentEntries.Run();

                end;
            }
        }
    }
}