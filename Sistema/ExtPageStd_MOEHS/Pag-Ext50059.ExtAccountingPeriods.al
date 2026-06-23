//INC0000182: Extension de tabla y page Accounting Period para añadir el campo % Incremento AF.
pageextension 50059 ExtAccountingPeriods extends "Accounting Periods"
{
    layout
    {
        addlast(Control1)
        {

            field("% Incremento AF"; "% Incremento AF")
            {
                ApplicationArea = All;
            }
            field("% Incremento AF 2"; "% Incremento AF 2")
            {
                ApplicationArea = All;
            }

        }
    }

    //-->INC0000217
    actions
    {
        addfirst(processing)
        {
            action("Copiar entre plantas")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Copy;
                Caption = 'Copy between companies';

                trigger OnAction()
                begin
                    CopyPeriodosContablesIntercompany;
                end;
            }
        }
    }


    local procedure CopyPeriodosContablesIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        Customer: Record Customer;
        TXT50002: Label 'Process completed successfully';

    begin
        TraspasoPeriodosContablesTodasEmpresasDirecto();
        CurrPage.UPDATE;
    END;




    local procedure TraspasoPeriodosContablesTodasEmpresasDirecto()
    var
        Company: Record 2000000006;
        Text001: Label 'The coefficients have been copied correctly.';
        AccountingPeriod: Record "Accounting Period";
        AccountingPeriodRec: Record "Accounting Period";

    begin

        if AccountingPeriodRec.Findset() then begin
            repeat
                if Company.FindSet() then begin
                    REPEAT
                        AccountingPeriod.Reset();
                        AccountingPeriod.ChangeCompany(Company.Name);
                        AccountingPeriod.SetRange("Starting Date", AccountingPeriodRec."Starting Date");
                        if AccountingPeriod.FindFirst() then begin
                            AccountingPeriod."% Incremento AF" := AccountingPeriodRec."% Incremento AF";
                            AccountingPeriod."% Incremento AF 2" := AccountingPeriodRec."% Incremento AF 2";
                            AccountingPeriod.Modify();
                        end
                        else begin
                            AccountingPeriod.Init();
                            AccountingPeriod.Copy(AccountingPeriodRec);
                            AccountingPeriod.Insert();
                        end;
                    until Company.NEXT = 0;
                end;
            until AccountingPeriodRec.Next() = 0;
        end;

        Message(Text001);
    end;
    //<--INC0000217
}
