page 50199 "Lista Consumos disponibles OP"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Consumos disponibles O.P";
    DeleteAllowed = false;
    InsertAllowed = false;
    Caption = 'List of available Production Orders consumptions';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Status; Status)
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Prod. Order No."; "Prod. Order No.")
                {
                    Caption = 'Prod. Order No.';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Prod. Order Line No."; "Prod. Order Line No.")
                {
                    Caption = 'Prod. Order Line No.';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Line No."; "Line No.")
                {
                    Caption = 'Line No.';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Item No."; "Item No.")
                {
                    Caption = 'Item No.';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field(Description; Description)
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field(Quantity; Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field(Position; Position)
                {
                    Caption = 'Position';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Variant Code"; "Variant Code")
                {
                    Caption = 'Variant Code';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Location Code"; "Location Code")
                {
                    Caption = 'Location Code';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }


                field("Lot No."; "Lot No.")
                {
                    Caption = 'Lot No.';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Leído"; "Leído")
                {
                    Caption = 'Read';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Cantidad pendiente"; "Cantidad pendiente")
                {
                    Caption = 'Outstanding quantity';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Cantidad devuelta"; "Cantidad devuleta")
                {
                    Caption = 'Returned quantity';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }


                field("Cantidad OP"; "Cantidad OP")
                {
                    Caption = 'Production Order Quantity';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("NumPos"; "NumPos")
                {
                    Caption = 'NumPos';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }

                field(Position2; Position2)
                {
                    Caption = 'Position2';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("NumPos2"; "NumPos2")
                {
                    Caption = 'NumPos2';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }
                field("Cantidad esperada"; "Cantidad esperada")
                {
                    Caption = 'Expected quantity';
                    ApplicationArea = All;
                    Editable = BoolEditable;
                }

            }
        }
    }

    //-->INC0000159
    trigger OnOpenPage()
    begin
        if NOP <> '' then begin
            SetFilter(Status, 'Released');
            SetFilter("Prod. Order No.", NOP);
            BoolEditable := false;
        end
        else begin
            BoolEditable := true;
        end;
    end;


    var
        NOP: Code[20];
        BoolEditable: Boolean;



    procedure setOP(RecOP: Code[20])
    begin
        NOP := RecOP;
    end;
    //<--INC0000159
}