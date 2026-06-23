page 50211 "Requerimientos Factbox"
{
    // 284 19.04.21 VCC: Creación factBox requerimientos.

    Caption = 'Requerimientos Factbox';
    PageType = CardPart;
    SourceTable = 36;

    layout
    {
        area(content)
        {
            group("Requerimientos almacén")
            {
                Caption = 'Warehouse Requirements';
                field(WarehouseReq; WarehouseReq)
                {
                    Caption = 'Warehouse Requirements';
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
            group("Requerimientos Logística")
            {
                Caption = 'Logistic Requirements';
                field(LogisticReq; LogisticReq)
                {
                    Caption = 'Logistic Requirements';
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
            group("Requerimientos QC")
            {
                Caption = 'QC Requirements';
                field(QCReq; QCReq)
                {
                    Caption = 'QC Requirements';
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
            group("Client Remarks")
            {
                Caption = 'Client Remarks';
                field(ClientRemarks; ClientRemarks)
                {
                    Caption = 'Client Remarks';
                    MultiLine = true;
                    ShowCaption = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        WarehouseReq := GetWarehouseReq;
        LogisticReq := GetLogisticReq;
        QCReq := GetQCReq;
        ClientRemarks := GetClientRemarks;
    end;

    var
        StyleTxt: Text;
        ShowCustomerNo: Boolean;
        WarehouseReq: Text;
        LogisticReq: Text;
        QCReq: Text;
        ClientRemarks: Text;

    local procedure ShowDetails()
    begin
        PAGE.RUN(PAGE::"Customer Card", Rec);
    end;

    procedure SetCustomerNoVisibility(Visible: Boolean)
    begin
        ShowCustomerNo := Visible;
    end;

    procedure GetWarehouseReq(): Text
    var
        TempBlob: Codeunit 4100;
        DeliverySpecipications: Record 50023;
        SalesHeader: Record 36;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;
        InStream: InStream;
        TypeHelper: Codeunit "Type Helper";
        CR: Text;
    begin
        //>> [02]:P0019

        //cargar datos de requerimientos.
        //si hay datos en la tabla editable, coger información de allí, sino de DeliverySpecipications
        IF Editarfactboxrequerimientos.GET("Document Type", "No.") THEN BEGIN
            EXIT(Editarfactboxrequerimientos."Warehouse Req New");
        END ELSE BEGIN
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
                        EXIT(DeliverySpecipications."Location Request");
                    END ELSE
                        EXIT('');
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;

    procedure GetLogisticReq(): Text
    var
        TempBlob: Codeunit 4100;
        DeliverySpecipications: Record 50023;
        SalesHeader: Record 36;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;
        InStream: InStream;
        TypeHelper: Codeunit "Type Helper";
        CR: Text;
    begin
        //>> [02]:P0019
        //cargar datos de requerimientos.
        //si hay datos en la tabla editable, coger información de allí, sino de DeliverySpecipications
        IF Editarfactboxrequerimientos.GET("Document Type", "No.") THEN BEGIN
            EXIT(Editarfactboxrequerimientos."Logistics Req New");
        END ELSE BEGIN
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

                        EXIT(DeliverySpecipications."Logistic Request");
                    END ELSE
                        EXIT('');
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;

    procedure GetQCReq(): Text
    var
        TempBlob: Codeunit 4100;
        DeliverySpecipications: Record 50023;
        SalesHeader: Record 36;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;
        InStream: InStream;
        TypeHelper: Codeunit "Type Helper";
        CR: Text;
    begin
        //>> [02]:P0019
        //cargar datos de requerimientos.
        IF Editarfactboxrequerimientos.GET("Document Type", "No.") THEN BEGIN
            EXIT(Editarfactboxrequerimientos."QC Req New");
        END ELSE BEGIN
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
                        EXIT(DeliverySpecipications."Laboratory Request");
                    END ELSE
                        EXIT('');
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;


    procedure GetClientRemarks(): Text
    var
        TempBlob: Codeunit 4100;
        DeliverySpecipications: Record 50023;
        SalesHeader: Record 36;
        SalesLine: Record 37;
        Editarfactboxrequerimientos: Record 50090;
        InStream: InStream;
        TypeHelper: Codeunit "Type Helper";
        CR: Text;
    begin
        //>> [02]:P0019
        //cargar datos de requerimientos.
        IF Editarfactboxrequerimientos.GET("Document Type", "No.") THEN BEGIN
            EXIT(Editarfactboxrequerimientos."Client Remarks");
        END ELSE BEGIN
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
                        EXIT(DeliverySpecipications."Client Remarks");
                    END ELSE
                        EXIT('');
                END ELSE
                    EXIT('');
            END ELSE
                EXIT('');
        END;
    end;
}

