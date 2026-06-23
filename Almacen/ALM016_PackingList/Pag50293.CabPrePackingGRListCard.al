page 50293 "Cab. Pre-Packing GR List Card"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Cab. Pre-Packing List";
    SourceTableView = where("Tipo Registro" = filter("Cab. Packing List"));
    Caption = 'Cab. Pre-Packing GR List Card';
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Tipo Registro"; "Tipo Registro")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Documento origen"; "Documento origen")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Nº Pedido"; "Nº Pedido")
                {
                    ApplicationArea = All;
                }
                field(Producto; Producto)
                {
                    ApplicationArea = All;
                }
                field("Descripción"; "Descripción")
                {
                    ApplicationArea = All;
                }
                field("Total Cdad. Pallets"; "Total Cdad. Pallets")
                {
                    ApplicationArea = All;
                }
                field("Total Cdad. Packages"; "Total Cdad. Packages")
                {
                    ApplicationArea = All;
                }
                field("Total Peso Neto (gr)"; "Total Peso Neto (Kg)")
                {
                    ApplicationArea = All;
                    Caption = 'Total Peso Neto (gr)';
                }
                field("Total Peso Bruto (gr)"; "Total Peso Bruto (Kg)")
                {
                    ApplicationArea = All;
                    Caption = 'Total Peso Bruto (gr)';
                }
                field("Total Vol. Real (m3)"; "Total Vol. Real (m3)")
                {
                    ApplicationArea = All;
                }
                field("Total Vol. Ap. (m3)"; "Total Vol. Ap. (m3)")
                {
                    ApplicationArea = All;
                }
                field("Fecha Preparación"; "Fecha Preparación")
                {
                    ApplicationArea = All;
                }
                field("Fecha Disponibilidad"; "Fecha Disponibilidad")
                {
                    ApplicationArea = All;
                }
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                }
                field(Commets; Commets)
                {
                    ApplicationArea = All;
                }
                field("Prepacking disponible"; "Prepacking disponible")
                {
                    ApplicationArea = All;
                }
            }
            part(PrePackingListSubform; "Pre-Packing GR List Subform")
            {
                ApplicationArea = All;
                SubPageLink = "Tipo Registro" = FIELD("Tipo Registro"), "Nº Prepacking" = FIELD("Nº Prepacking"), "Nº Pedido" = FIELD("Nº Pedido"), Producto = FIELD(Producto);
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AutomaticPrePacking)
            {
                ApplicationArea = All;
                Caption = 'Automatic Pre-Packing List';
                Image = AutoReserve;

                trigger OnAction()
                var
                    LineasPrepacking: Record "Lineas Pre-Packing List";
                    SalesLine: Record "Sales Line";
                    MoehsMgt: Codeunit "Moehs Mgt.";
                    Text001: Label 'Are you sure you want to create automatic packing?';
                begin
                    // LineasPrepacking.Reset();
                    // LineasPrepacking.SetRange("Tipo Registro", Rec."Tipo Registro");
                    // LineasPrepacking.SetRange("Nº Pedido", Rec."Nº Pedido");
                    // LineasPrepacking.SetRange("Nº Prepacking", Rec."Nº Prepacking");
                    // if LineasPrepacking.FindSet() then
                    //     repeat
                    //         LineasPrepacking.Delete();
                    //     until LineasPrepacking.Next() = 0;

                    if Confirm(Text001, false) then begin
                        SalesLine.Reset();
                        //SalesLine.SetRange("Document Type", SourceDocType);
                        SalesLine.SetRange("Document No.", Rec."Nº Pedido");
                        SalesLine.SetRange(Type, SalesLine.Type::Item);
                        SalesLine.SetFilter(Quantity, '<>0');
                        SalesLine.FindFirst();
                        MoehsMgt.CreatePackingLotDetail(Rec, SalesLine);
                    end;
                end;
            }
            action("Imprimir")
            {
                Caption = 'Print';
                Image = Print;

                trigger OnAction();
                begin
                    Rec.SetRange("Nº Prepacking", "Nº Prepacking");
                    REPORT.RunModal(REPORT::"Pre-Packing List", true, true, Rec);
                    Rec.Reset();
                end;

            }

        }
    }

    var
        EditarLaPage: Boolean;
        EnviarElMail: Boolean;

    trigger OnOpenPage()
    begin
        CurrPage.Editable := EditarLaPage;
    end;

    trigger OnClosePage()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.GET(SalesHeader."Document Type"::Order, "Nº Pedido");

        // IF (EditarLaPage = TRUE) AND (EnviarElMail = TRUE) THEN BEGIN
        //     SMTPMailSetup.GET;
        //     SMTPMail.CreateMessage('Pre-Packing',
        //                              SMTPMailSetup."User ID",
        //                              'gpo.planificacion.logistica@moehs.es',
        //                              'Pre-Packing modificado',
        //                              STRSUBSTNO('Pre-Packing del pedido %1 ha sido modificado por el usuario %2', "Nº Pedido", USERID),
        //                              TRUE);
        //     SMTPMail.Send;
        // END;
    end;

    procedure EditarPage(VerEditar: Boolean)
    begin
        EditarLaPage := VerEditar;
    end;
}