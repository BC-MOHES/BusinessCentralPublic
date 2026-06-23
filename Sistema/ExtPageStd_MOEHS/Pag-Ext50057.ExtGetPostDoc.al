pageextension 50057 "ExtGetPostDoc" extends "Get Post.Doc - P.RcptLn Sbfrm"
{
    layout
    {
        addafter("No.")
        {
            field("Order No."; "Order No.")
            {
                ApplicationArea = All;
            }
        }
    }
}