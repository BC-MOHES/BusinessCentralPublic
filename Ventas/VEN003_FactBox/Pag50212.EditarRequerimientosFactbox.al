page 50212 "Editar requerimientos factbox"
{
    // 284 30.04.21 VCC: Creación.

    Caption = 'Delivery Specifications Card';
    Description = '250';
    PageType = Card;
    SourceTable = 50090;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Warehouse Req"; WCR)
                {
                    Caption = 'Warehouse Requirements';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SetWHReq(WCR);
                    end;
                }
                field("Logistics Req"; WLR)
                {
                    Caption = 'Logistic Requirements';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SetLogReq(WLR);
                    end;
                }
                field("QC Req"; QCR)
                {
                    Caption = 'QC Requirements';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SetQCReq(QCR);
                    end;
                }
                field("Client Remarks"; "Client Remarks")
                {
                    Caption = 'Client Remarks';
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        CR := GetCR;
                        SetCR(CR);
                    end;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Receipt")
            {
                Caption = '&Receipt';
                Image = Receipt;
                action("Registrar diferencia")
                {
                    Caption = 'Update specifications sheet';
                    Image = PostApplication;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalesHeader: Record 36;
                        SalesLine: Record 37;
                        DeliverySpecipications: Record 50023;
                        RequerimientosFactbox: Record "Editar factbox requerimientos";
                        Text001: Label 'Do you confirm that you want to update the specifications sheet with this data?';
                        Text002: Label 'The requirements for product %1 and customer %2 have been modified';
                        Text003: Label 'The requirements have been created for product %1 and customer %2';
                    begin
                        IF CONFIRM(Text001, TRUE) THEN BEGIN
                            IF SalesHeader.GET("Document Type", "No.") THEN BEGIN
                                SalesLine.RESET;
                                SalesLine.SETRANGE("Document Type", SalesHeader."Document Type");
                                SalesLine.SETRANGE("Document No.", SalesHeader."No.");
                                SalesLine.SETRANGE(Type, SalesLine.Type::Item);
                                IF SalesLine.FINDFIRST THEN BEGIN
                                    DeliverySpecipications.RESET;
                                    DeliverySpecipications.SETRANGE("Customer No.", SalesHeader."Sell-to Customer No.");
                                    DeliverySpecipications.SETRANGE("Item No.", SalesLine."No.");
                                    IF DeliverySpecipications.FINDLAST THEN BEGIN
                                        DeliverySpecipications."Location Request" := "Warehouse Req New";
                                        DeliverySpecipications."Logistic Request" := "Logistics Req New";
                                        DeliverySpecipications."Laboratory Request" := "QC Req New";
                                        DeliverySpecipications."Client Remarks" := "Client Remarks";
                                        DeliverySpecipications.MODIFY;
                                        Message(Text002, SalesLine."No.", SalesHeader."Sell-to Customer No.");
                                    END
                                    else begin
                                        DeliverySpecipications.Reset();
                                        DeliverySpecipications.Init();
                                        DeliverySpecipications.Validate("Customer No.", SalesHeader."Sell-to Customer No.");
                                        DeliverySpecipications.Validate("Item No.", SalesLine."No.");
                                        DeliverySpecipications."Location Request" := "Warehouse Req New";
                                        DeliverySpecipications."Logistic Request" := "Logistics Req New";
                                        DeliverySpecipications."Laboratory Request" := "QC Req New";
                                        DeliverySpecipications."Client Remarks" := "Client Remarks";
                                        DeliverySpecipications.Insert(true);
                                        Message(Text003, SalesLine."No.", SalesHeader."Sell-to Customer No.");
                                    end;
                                END;
                            END;
                        END;



                        CurrPage.CLOSE;
                    end;
                }
                action("Actualizar pedido/oferta")
                {
                    Caption = 'Update order/quote';
                    Image = PostApplication;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        SalesHeader: Record 36;
                        SalesLine: Record 37;
                        DeliverySpecipications: Record 50023;
                        RequerimientosFactbox: Record "Editar factbox requerimientos";
                        Text001: Label 'Do you confirm that you want to update the order/offer information with this data?';
                    begin
                        //ACTUALIZAR INFO DEL PEDIDO/OFERTA
                        IF CONFIRM(Text001, TRUE) THEN BEGIN
                            IF RequerimientosFactbox.GET("Document Type", "No.") THEN BEGIN
                                RequerimientosFactbox."Warehouse Req New" := "Warehouse Req New";
                                RequerimientosFactbox."Logistics Req New" := "Logistics Req New";
                                RequerimientosFactbox."QC Req New" := "QC Req New";
                                RequerimientosFactbox."Client Remarks" := "Client Remarks";
                                if SalesHeader.get("Document Type", "No.") then begin
                                    SalesHeader."Client Remarks" := "Client Remarks";
                                    SalesHeader."Logistic Request" := "Logistics Req New";
                                    SalesHeader."Location Request" := "Warehouse Req New";
                                    SalesHeader."Laboratoy Request" := "QC Req New";
                                    SalesHeader.Modify();
                                end;
                            end;
                        end;
                        CurrPage.CLOSE;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        WCR := GetWCR;
        WLR := GetWLR;
        QCR := GetQCR;
        CR := GetCR;
    end;

    trigger OnClosePage()
    var
        SalesHeader: Record "Sales Header";
    begin
        if SalesHeader.get("Document Type", "No.") then begin
            SalesHeader."Client Remarks" := "Client Remarks";
            SalesHeader."Logistic Request" := "Logistics Req New";
            SalesHeader."Location Request" := "Warehouse Req New";
            SalesHeader."Laboratoy Request" := "QC Req New";
            SalesHeader.Modify();
        end;
    end;

    var
        WLR: Text;
        WCR: Text;
        fieldeditable: Boolean;
        QCR: Text;
        CR: Text;

    local procedure GetWCR(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;


    begin


        EXIT("Warehouse Req New");


    end;

    local procedure GetWLR(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;

    begin


        EXIT("Logistics Req New");
    end;

    local procedure GetQCR(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;

    begin


        EXIT("QC Req New");
    end;

    local procedure GetCR(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;

    begin

        EXIT("Client Remarks");

    end;
}

