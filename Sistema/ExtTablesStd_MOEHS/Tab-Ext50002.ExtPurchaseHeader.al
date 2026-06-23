tableextension 50002 "ExtPurchase Header" extends "Purchase Header"
{
    fields
    {
        field(50010; "Inv. Sujeto Pasivo"; Boolean)
        {
            Caption = 'Inv. Passive subject';
            DataClassification = ToBeClassified;
        }
        field(50020; Confirmado; Boolean)
        {
            Caption = 'Confirmed';
            DataClassification = ToBeClassified;
        }
        field(50030; "Pre-Packing Ok"; Boolean)
        {
            Caption = 'Pre-Packing Ok';
            DataClassification = ToBeClassified;
        }
        field(50050; "Numero de Propuesta"; Text[100])
        {
            Caption = 'Proposal No.';
            DataClassification = ToBeClassified;
        }
        field(50051; "Descripción producto"; Text[50])
        {
            Caption = 'Item Description';
            DataClassification = ToBeClassified;
        }
        field(50052; "Purch. Order No."; Code[20])
        {
            Caption = 'Purch. Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order), "Buy-from Vendor No." = field("Buy-from Vendor No."));
            trigger OnValidate()
            begin
                TestField("Document Type", "Document Type"::"Return Order");
            end;
        }
        field(50053; Cerrado; Boolean)
        {
            Caption = 'Closed';
            DataClassification = ToBeClassified;
        }
        field(50054; "Cantidad línea"; Decimal)
        {
            Caption = 'Line Quantity';
            DataClassification = ToBeClassified;
        }
        field(50055; Finalizado; Boolean)
        {
            Caption = 'Finished';
            DataClassification = ToBeClassified;
        }
        field(50056; "Código Producto"; Code[20])
        {
            Caption = 'Item Code';
            DataClassification = ToBeClassified;
        }
        field(50057; "Código variante"; Code[20])
        {
            Caption = 'Variant Code';
            DataClassification = ToBeClassified;
        }
        field(50060; "Contract No."; Code[20])
        {
            Caption = 'Contract No.';
            DataClassification = ToBeClassified;
        }
        field(50061; "Nº propuesta compra"; Code[20])
        {
            Caption = 'Purchase Proposal No.';
            DataClassification = ToBeClassified;
        }
        field(50086; "Alm. gestion tercero"; Boolean)
        {
            Caption = 'Third party management warehouse';
            DataClassification = ToBeClassified;
        }
        field(50087; "Direccion almacen"; Text[20])
        {
            Caption = 'Warehouse Address';
            DataClassification = ToBeClassified;
        }
        field(50088; "V. Bienes Consigna"; Boolean)
        {
            Caption = 'V. Consignment Goods';
            DataClassification = ToBeClassified;
        }
        field(50089; PeriodoPosteriorFecha; Date)
        {
            Caption = 'PeriodoPosteriorFecha';
            DataClassification = ToBeClassified;
        }
        field(50090; ADeducirEnPeriodoPosterior; Boolean)
        {
            Caption = 'To Deduct In Later Period';
            DataClassification = ToBeClassified;
        }
        field(50091; "Fecha Reg. SII"; Date)
        {
            Caption = 'SII Registration Date';
            DataClassification = ToBeClassified;
        }
        field(50094; "No subir SII"; Boolean)
        {
            Caption = 'Do not raise IBS';
            DataClassification = ToBeClassified;
        }
        field(50096; "Ref. Externa"; Text[60])
        {
            Caption = 'External Reference';
            DataClassification = ToBeClassified;
        }
        field(50097; "Factura Simplificada Id. Dest."; Boolean)
        {
            Caption = 'Simplified Invoice Id. Dest.';
            DataClassification = ToBeClassified;
        }
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
        }
        field(50601; "Nº envio S4"; Integer)
        {
            Caption = 'Shipment s4 No.';
            DataClassification = ToBeClassified;
        }
        field(55051; "Purch. Template Code"; Code[10])
        {
            Caption = 'Purch. Template Code';
            DataClassification = ToBeClassified;
        }
        field(55052; "Recepción requerida"; Boolean)
        {
            Caption = 'Reception required';
            DataClassification = ToBeClassified;
        }
        field(56000; Comentario; BLOB)
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
        }
        field(56010; Observaciones; Text[100])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }
        field(56020; "Válido hasta fecha"; Date)
        {
            Caption = 'Valid until date';
            DataClassification = ToBeClassified;
        }
        field(56030; "Pedido en homologación"; Boolean)
        {
            Caption = 'Homologation order';
            DataClassification = ToBeClassified;
        }
        field(56040; "Nº producto"; Code[20])
        {
            Caption = 'Item No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Purchase Line"."No." where("Document Type" = field("Document Type"), "Document No." = field("No.")));
        }


        field(56041; "Usuario RFID"; Code[50])
        {
            Caption = 'RFID User';
            DataClassification = ToBeClassified;
        }
        field(56042; IBAN; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Vendor Bank Account".IBAN where("Vendor No." = field("Buy-from Vendor No."), Code = field("Vendor Bank Acc. Code")));
            Editable = false;
        }
        field(56043; Completado; Boolean)
        {
            Caption = 'Completed';
            DataClassification = ToBeClassified;
        }
        field(56044; "Nº Recepcion Almacen"; Code[20])
        {
            Caption = 'Warehouse Receipt No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Warehouse Receipt Line"."No." where("Source No." = field("No.")));
        }





        modify("Document Date")
        {
            trigger OnAfterValidate()
            var
                PurchLine: Record "Purchase Line";
            begin
                //>> ASB181214
                PurchLine.RESET;
                PurchLine.SETRANGE("Document Type", "Document Type");
                PurchLine.SETRANGE("Document No.", "No.");
                PurchLine.SETFILTER(Type, '<>%1', PurchLine.Type::" ");
                PurchLine.LOCKTABLE;
                IF PurchLine.FINDFIRST THEN BEGIN
                    REPEAT
                        PurchLine."Document Date" := "Document Date";
                        PurchLine.MODIFY;
                    UNTIL PurchLine.NEXT = 0;
                END;
                //<< ASB181214
            end;
        }


    }




    procedure SetComentario(NewComentario: text)
    var
        OutStream: OutStream;
    begin
        Clear(Comentario);
        Comentario.CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(NewComentario);
        Modify;
    end;

    procedure GeComentario() txtComentario: Text
    var
        MyInStream: InStream;

    begin
        Clear(txtComentario);
        Calcfields(Comentario);
        If Comentario.HasValue() then begin
            Comentario.CreateInStream(MyInStream);
            MyInStream.Read(txtComentario);
        end;
    end;

    procedure SendRecords2()
    var
        DocumentSendingProfile: Record "Document Sending Profile";
        ReportSelections: Record "Report Selections";
        DocTxt: Text[150];
    begin
        CheckMixedDropShipment;
        //OnSendRecordsOnAfterCheckMixedDropShipment(Rec);

        GetReportSelectionsUsageFromDocumentType(ReportSelections.Usage, DocTxt, 10);

        DocumentSendingProfile.SendVendorRecords(
          ReportSelections.Usage.AsInteger(), Rec, DocTxt, "Buy-from Vendor No.", "No.",
          FieldNo("Buy-from Vendor No."), FieldNo("No."));
    end;

    local procedure CheckMixedDropShipment()
    var
        MixedDropshipmentErr: Label 'You cannot print the return purchase order because it contains one or more lines for drop shipment in addition to regular purchase lines.';
    begin
        if HasMixedDropShipment then
            Error(MixedDropshipmentErr);
    end;

    local procedure HasMixedDropShipment(): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        HasDropShipmentLines: Boolean;
    begin
        PurchaseLine.SetRange("Document Type", "Document Type");
        PurchaseLine.SetRange("Document No.", "No.");
        PurchaseLine.SetFilter("No.", '<>%1', '');
        PurchaseLine.SetFilter(Type, '%1|%2', PurchaseLine.Type::Item, PurchaseLine.Type::"Fixed Asset");
        PurchaseLine.SetRange("Drop Shipment", true);

        HasDropShipmentLines := not PurchaseLine.IsEmpty;

        PurchaseLine.SetRange("Drop Shipment", false);

        exit(HasDropShipmentLines and not PurchaseLine.IsEmpty);
    end;

    local procedure GetReportSelectionsUsageFromDocumentType(var ReportSelectionsUsage: Enum "Report Selection Usage"; var DocTxt: Text[150]; Aux: Integer)
    var
        ReportSelections: Record "Report Selections";
        ReportDistributionMgt: Codeunit "Report Distribution Management";
        ReportUsage: Option;
    begin
        DocTxt := ReportDistributionMgt.GetFullDocumentTypeText(Rec);


        ReportUsage := Aux;
        //OnAfterGetReportSelectionsUsageFromDocumentType(Rec, ReportUsage, DocTxt);
        ReportSelectionsUsage := "Report Selection Usage".FromInteger(ReportUsage);
    end;

}
