page 50182 "Ficha solicitud reimpresion"
{
    // 049 07.03.19 VCC: Propuesta de compra.
    // 066 28.03.19 VCC: envíar datos líneas en email de aprobación.
    // 106 26.06.19 VCC: segundo aprobador.
    // 170 28.05.20 VCC: Mostrar campos "Fecha movimiento" y "Fecha Retest".
    // 173 05.06.20 VCC: Cambios en la impresión de etiqueta 6 rechazos. Imprimir etiquetas peso neto + resto.
    // 176 13.06.20 VCC: Cambios en impresión etiqueta 6 rechace.  Hacer impresión 0 con peso total.
    // 182 19.06.20 VCC: Estado lote.
    // 195 15.07.20 VCC: Gestionar más aprobadores de etiquetas.
    // 196 17.07.20 VCC: Gestionar aprobaciones por perfil.
    // 202 19.08.20 VCC: Enviar pesos a impresión.

    PageType = Card;
    SourceTable = 50093;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field(Date; Date)
                {
                    Editable = false;
                }
                field("User ID"; "User ID")
                {
                    Editable = false;
                }

                field("Modelo etiqueta"; "Modelo etiqueta")
                {
                    Editable = Rec.Status = Rec.Status::Nuevo;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
            }
            group("Approval Information")
            {
                Caption = 'Approval Information';
                ShowCaption = true;
                Visible = ShowApprovalFields;

                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Athorized by"; Rec."Athorized by")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Rejection Information")
            {
                Caption = 'Rejection Information';
                ShowCaption = true;
                Visible = ShowRejectionFields;

                field("Rejection Date"; Rec."Rejection Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Rejected By"; Rec."Rejected By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Rejection Reason")
            {
                Caption = 'Rejection Information';
                ShowCaption = true;
                Visible = ShowRejectionReason;

                field("Motivo rechazado"; Rec."Motivo rechazado")
                {
                    ApplicationArea = All;
                    Editable = Rec.Status = Rec.Status::"Pendiente de aprobación";
                    MultiLine = true;
                }
            }
            part(Lines; "Reprint Request Lines Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "No." = field(No);
                Editable = false;
            }
            group(LogSection)
            {
                Caption = 'Request Log';
                ShowCaption = true;


                part(LogList; "Reprint Request Log List")
                {
                    ApplicationArea = All;
                    SubPageLink = "Request No." = field(No);
                }
            }


        }
        area(FactBoxes)
        {
            part(ImpEtiqFB; "FB Impresión Etiquetas")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No. impresion" = field("Source ID");
                Visible = VisibleEtiquetas;
            }
            part(EtiqQRFB; "FB Etiquetas QR")
            {
                ApplicationArea = All;
                Provider = Lines;
                SubPageLink = "No. impresion" = field("Source ID");
                Visible = VisibleQR;
            }
            part(ImagenEtiqueta; "Imagen Linea Incidencia")
            {
                Caption = 'Label format';
                ApplicationArea = All;
                SubPageLink = Code = field("Modelo etiqueta");
                Editable = false;
            }
        }

    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";

                action(SelectLabels)
                {
                    Caption = 'Select labels';
                    Image = SelectEntries;
                    ApplicationArea = All;
                    ToolTip = 'This allows you to select the labels you wish to reprint.';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Status = Rec.Status::Nuevo;

                    trigger OnAction()
                    var
                        Mgt: Codeunit "Reprint Request Mgt";
                        Text001: Label 'You must select a label template before selecting labels.';
                        Text002: Label 'You cannot select tags if the request status is not "New"';
                    begin
                        if Rec."Modelo etiqueta" = '' then
                            Error(Text001);

                        if Rec.Status <> Rec.Status::Nuevo then
                            Error(Text002);

                        Mgt.SelectLabelsForRequest(Rec.No);
                        SetVisibilityFB();
                        CurrPage.Update(false);
                    end;
                }
                action(RequestApproval)
                {
                    Caption = 'Send for Approval';
                    Image = SendApprovalRequest;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Status = Rec.Status::Nuevo;

                    trigger OnAction()
                    var
                        Mgt: Codeunit "Reprint Request Mgt";
                        Text001: Label 'You must select a label template before selecting labels.';
                    begin
                        if Rec."Modelo etiqueta" = '' then
                            Error(Text001);

                        Mgt.SendForApproval(Rec.No);
                        CurrPage.Update(false);
                    end;
                }

                action(Approve)
                {
                    Caption = 'Approve';
                    Image = Approve;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Status = Rec.Status::"Pendiente de aprobación";

                    trigger OnAction()
                    var
                        Mgt: Codeunit "Reprint Request Mgt";
                    begin
                        Mgt.ApproveRequest(Rec.No);
                        CurrPage.Update(false);
                    end;
                }

                action(Reject)
                {
                    Caption = 'Reject';
                    Image = Reject;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Status = Rec.Status::"Pendiente de aprobación";

                    trigger OnAction()
                    var
                        Mgt: Codeunit "Reprint Request Mgt";
                        Reason: Text[250];
                        Text001: Label 'Enter the rejection reason:';
                        Text002: Label 'You must enter a rejection reason.';
                    begin

                        // Llamar a la Codeunit
                        Mgt.RejectRequest(Rec.No);

                        CurrPage.Update(false);
                    end;
                }
            }
        }
    }

    var
        LinesPage: Page "Reprint Request Lines Subpage";
        ImpEtiqRec: Record "Impresion etiquetas";
        EtiqQRRec: Record "Etiquetas QR";
        LineRec: Record "Reprint Request Line";
        VisibleEtiquetas: Boolean;
        VisibleQR: Boolean;
        EditableModelo: Boolean;
        ShowApprovalFields: Boolean;
        ShowRejectionFields: Boolean;
        ShowRejectionReason: Boolean;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        InventorySetup: Record 313;
        NoSeries: Record 308;
        NoSeriesManagement: Codeunit 396;
    begin
        // Asignar número de serie ANTES de mostrar la página
        if Rec.No = '' then begin
            InventorySetup.Get();
            InventorySetup.TestField("Nº serie reimpresión etiquetas");
            NoSeries.Get(InventorySetup."Nº serie reimpresión etiquetas");
            Rec.No := NoSeriesManagement.GetNextNo(NoSeries.Code, WorkDate, true);
        end;

        // Rellenar fecha y usuario
        Rec.Date := WorkDate;
        Rec."User ID" := UserId();
    end;

    procedure SetVisibilityFB()
    begin
        if "Modelo etiqueta" <> '' then begin
            if format("Modelo etiqueta").Contains('QR') then begin
                VisibleQR := true;
                VisibleEtiquetas := false;
            end
            else begin
                VisibleQR := false;
                VisibleEtiquetas := true;
            end;
        end
        else begin
            VisibleQR := false;
            VisibleEtiquetas := false;
        end;
    end;

    trigger OnOpenPage()
    begin
        SetVisibilityFB();

    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.ImagenEtiqueta.Page.SetVisibilityActions(false);
        ShowApprovalFields := Rec.Status = Rec.Status::Impreso;
        ShowRejectionFields := Rec.Status = Rec.Status::Rechazado;
        ShowRejectionReason := (Rec.Status = Rec.Status::"Pendiente de aprobación") or
        (Rec.Status = Rec.Status::Rechazado);
    end;



}