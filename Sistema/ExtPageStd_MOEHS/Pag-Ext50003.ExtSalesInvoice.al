pageextension 50003 "ExtSalesInvoice" extends "Sales Invoice"
{
    layout
    {
        addlast(General)
        {
            //+Q17181 FIN005
            field("Gastos Aduana Destino (Euros)"; "Gastos Aduana Destino (Euros)")
            {
                ApplicationArea = All;
            }
            field("Flete - Precio/Kg (Euros)"; "Flete - Precio/Kg (Euros)")
            {
                ApplicationArea = All;
            }
            field("Importe Seguro (Divisa) New"; "Importe Seguro (Divisa) New")
            {
                ApplicationArea = All;
            }
            field("Importe Flete (Divisa)"; "Importe Flete (Divisa)")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Importe Flete"; "Importe Flete")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
            field("Nº pedido"; "Nº pedido")
            {
                ApplicationArea = All;
            }
            field("Receivable Bank"; "Receivable Bank")
            {
                ApplicationArea = All;
            }
        }
        addafter("Salesperson Code")
        {
            //+Q17181 FIN005
            field("2nd Salesperson Code"; Rec."2nd Salesperson Code")
            {
                ApplicationArea = All;
            }
            field("3rt Salesperson Code"; Rec."3rt Salesperson Code")
            {
                ApplicationArea = All;
            }
            //-Q17181 FIN005
        }
        addafter("Currency Code")
        {
            field("Currency Factor"; "Currency Factor")
            {
                ApplicationArea = All;
                Editable = true;
            }
        }
        modify("Sell-to Customer No.")
        {

            trigger OnBeforeValidate()
            var
                Customer: Record Customer;
                Series: Record "No. Series";
                NSeries: Record "No. Series Line";
                NSeries2: Record "No. Series Line";
                Utilizado: Code[30];
                LineNo: Integer;
            begin
                //+Q17181 FIN005
                if Customer.Get(Rec."Sell-to Customer No.") then begin
                    Rec.Validate("Salesperson Code", Customer."Salesperson Code");
                    Rec.Validate("2nd Salesperson Code", Customer."2nd Salesperson Code");
                    Rec.Validate("3rt Salesperson Code", Customer."3rt Salesperson Code");
                end;
                //-Q17181 FIN005



            end;
        }
    }
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast(Action9)
        {



        }

        addlast(processing)
        {
            group("Imprimir")
            {
                Image = Print;
                Caption = 'Print';
                action("Imprimir Factura")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'Print Invoice';

                    trigger OnAction()
                    var
                        Fact: Record "Sales Header";
                        RpFactura: Report 50001;
                        RpFacturaMalta: Report 50057;
                    begin
                        if CompanyName = 'Moehs Iberica SL Branch Malta' then begin
                            CLEAR(RpFacturaMalta);
                            Fact.RESET;
                            Fact.SETRANGE("No.", "No.");
                            RpFacturaMalta.SETTABLEVIEW(Fact);
                            RpFacturaMalta.RUNMODAL;
                        end
                        else begin
                            CLEAR(RpFactura);
                            Fact.RESET;
                            Fact.SETRANGE("No.", "No.");
                            RpFactura.SETTABLEVIEW(Fact);
                            RpFactura.RUNMODAL;
                        end;
                    end;
                }
                action("Imprimir Factura x Pedido")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'Print Invoice x Order';

                    trigger OnAction()
                    var
                        RpFactura: Report "Sales - Pre-Invoice from Order";
                    begin
                        CLEAR(RpFactura);
                        RpFactura.SetInfoFactura(Rec."No.", Rec."Nº pedido");
                        RpFactura.RUNMODAL;
                    end;
                }
                action("Imprimir Factura Aduana")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'Print Customs Invoice';

                    trigger OnAction()
                    var
                        Fact: Record "Sales Header";
                        RpFacturaAduana: Report 50003;
                    begin
                        CLEAR(RpFacturaAduana);
                        Fact.RESET;
                        Fact.SETRANGE("No.", "No.");
                        RpFacturaAduana.SETTABLEVIEW(Fact);
                        RpFacturaAduana.RUNMODAL;
                    end;
                }
                action("Imprimir Factura Aduana MALTA")
                {
                    ApplicationArea = All;
                    Image = Print;
                    Caption = 'Print MALTA Customs Invoice';

                    trigger OnAction()
                    var
                        FactM: Record "Sales Header";
                        RpFacturaAduanaM: Report 50057;
                    begin
                        CLEAR(RpFacturaAduanaM);
                        FactM.RESET;
                        FactM.SETRANGE("No.", "No.");
                        RpFacturaAduanaM.SETTABLEVIEW(FactM);
                        RpFacturaAduanaM.RUNMODAL;
                    end;
                }
            }
            action(CalcularFlete)
            {
                Caption = 'Calculate Freight';
                Image = Travel;
                ApplicationArea = All;
            }
        }
        addlast(navigation)
        {
            //Q18449 LOG023_01
            action(DocumentText)
            {
                Caption = 'Documents texts';
                ApplicationArea = All;
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Document Texts";
                RunPageLink = Type = const(Document), Code = field("No."), "Document Type" = const('Factura venta');
            }
        }
    }
}
