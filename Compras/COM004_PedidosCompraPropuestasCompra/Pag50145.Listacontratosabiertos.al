page 50145 "Lista contratos abiertos"
{
    Caption = 'Open contracts list';
    PageType = List;
    SourceTable = "Líneas contrato";
    SourceTableView = WHERE(Type = FILTER(Item));
    Editable = FALSE;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the value of the Outstanding Quantity field.';
                    ApplicationArea = All;
                }
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                }

                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                    ToolTip = 'Specifies the value of the Manufacturer Code field.';
                    ApplicationArea = All;
                }
                field("Manufacturer Name"; Rec."Manufacturer Name")
                {
                    ToolTip = 'Specifies the value of the Manufacturer Name field.';
                    ApplicationArea = All;
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
                    ApplicationArea = All;
                }
                field("Fecha de vencimiento"; "Fecha de vencimiento")
                {
                    ApplicationArea = All;
                }
                field("Cerrado Cabecera"; "Cerrado Cabecera")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Nuevo contrato")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'New contract';

                RunObject = Page "Contrato compra";
                RunPageMode = Create;
            }

            action("Ficha contrato")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Contract record';

                trigger OnAction();
                begin
                    Contrato.RESET;
                    Contrato.SETRANGE("No.", Rec."Document No.");
                    IF Contrato.FINDSET THEN
                        PAGE.RUNMODAL(50143, Contrato);

                end;
            }

        }

    }


    //variables globales
    var
        Contrato: record 50084;




}
