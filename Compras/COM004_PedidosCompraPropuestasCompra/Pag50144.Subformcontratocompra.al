page 50144 "Subform contrato compra"
{
    Caption = 'Subform purchase contract';
    PageType = ListPart;
    SourceTable = "Líneas contrato";
    DelayedInsert = true;
    MultipleNewLines = true;
    AutoSplitKey = true;
    LinksAllowed = false;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                }
                field("Fecha de vencimiento"; "Fecha de vencimiento")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Finalizado; Finalizado)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Cerrado; Cerrado)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Type"; Rec."Type")
                {
                    ToolTip = 'Specifies the value of the Type field.';
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field("Nº CAS"; Rec."Nº CAS")
                {
                    ToolTip = 'Specifies the value of the Nº CAS field.';
                    ApplicationArea = All;
                }
                field("Manufacturer Code"; Rec."Manufacturer Code")
                {
                    ToolTip = 'Specifies the value of the Manufacturer Code field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    //ToolTip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ToolTip = 'Specifies the value of the Outstanding Quantity field.';
                    ApplicationArea = All;
                }
                field("Cdad. devoluciones"; Rec."Cdad. devoluciones")
                {
                    ToolTip = 'Specifies the value of the Cdad. devoluciones field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ToolTip = 'Specifies the value of the Direct Unit Cost field.';
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 5;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ToolTip = 'Specifies the value of the Unit Cost (LCY) field.';
                    ApplicationArea = All;
                }
                field("Currency Code"; "Currency Code")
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
            action("Pedidos - Todas las empresas")
            {
                Caption = 'Orders - All companies';

                trigger OnAction()
                var
                    CurrentPurchLine: Record "Purchase Line";
                    recCompany: Record Company;
                    PurchLine: Record "Purchase Line";
                    recTemporaryPurchLine: Record "Purchase Line" temporary;
                begin

                    //CurrentPurchLine := Rec;
                    recCompany.RESET;
                    recTemporaryPurchLine.Reset();

                    PurchLine.RESET;
                    PurchLine.CHANGECOMPANY(recCompany.Name);
                    PurchLine.SETCURRENTKEY("Document Type", "Nº contrato compra", "Nº lín. contrato compra");
                    PurchLine.SETRANGE("Document Type", PurchLine."Document Type"::Order);
                    PurchLine.SETRANGE("Nº contrato compra", Rec."Document No.");
                    PurchLine.SETRANGE("Nº lín. contrato compra", Rec."Line No.");
                    IF PurchLine.FINDFIRST THEN BEGIN
                        REPEAT
                            recTemporaryPurchLine.INIT;
                            recTemporaryPurchLine.TRANSFERFIELDS(PurchLine);
                            //recTemporaryPurchLine.Company := recCompany.Name;
                            recTemporaryPurchLine.INSERT;
                        UNTIL PurchLine.NEXT = 0;
                    END;


                    recTemporaryPurchLine.RESET;
                    recTemporaryPurchLine.SETCURRENTKEY("Document Type", "Nº contrato compra", "Nº lín. contrato compra");
                    recTemporaryPurchLine.SETRANGE("Document Type", recTemporaryPurchLine."Document Type"::Order);
                    recTemporaryPurchLine.SETRANGE("Nº contrato compra", Rec."Document No.");
                    recTemporaryPurchLine.SETRANGE("Nº lín. contrato compra", Rec."Line No.");
                    PAGE.RUNMODAL(PAGE::"All Purchase Lines", recTemporaryPurchLine);
                end;
            }
        }
    }
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //InitType;    
    end;
}
