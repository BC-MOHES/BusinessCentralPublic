page 50016 "Commissions Customer/Item"
{
    //Q17181 FIN005
    ApplicationArea = All;
    Caption = 'Commissions Customer/Item';
    PageType = List;
    SourceTable = "Commissions Item/Customer";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ApplicationArea = All;
                }
                field("Salesperson Name"; "Salesperson Name")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; "Customer Name")
                {
                    ApplicationArea = All;
                }
                field("% Commission"; Rec."% Commission")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        if VarHacer then
            SetFilter("Customer No.", VarNumero);
    end;

    var
        VarHacer: Boolean;
        VarNumero: Code[20];

    procedure SetFilter(Hacer: Boolean; Numero: Code[20])
    begin
        VarHacer := Hacer;
        VarNumero := Numero;
    end;
}
