/// <summary>
/// Page Signature Cleaner Pad (ID 50039).
/// </summary>
page 50039 "Signature Cleaner Pad"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;
    Editable = true;


    layout
    {
        area(Content)
        {
            group(Signature)
            {
                usercontrol(Do_SignaturePad; SignaturePad_Ctrl)
                {
                    ApplicationArea = All;
                    Visible = true;

                    trigger SignatureTaken(PhotoText: Text)
                    var
                        RecImagenesyTexto: Record "Registro limpieza";
                        Outstream: OutStream;
                        Base64Convert: Codeunit "Base64 Convert";
                        Aux1: Text;
                        Text001: Label 'The signature has been saved';
                    begin
                        //SE PUEDE HACER COMO EL DE ARRIBA COGIENDO EL FORMULARIO QUE NOS INTERESA O COGIENDOLO DE LA TABLA --> ESTA ÚLTIMA PARA USARLO EN MÁS SITIOS
                        RecImagenesyTexto.Init();
                        IF RecImagenesyTexto.Get(NMov) then BEGIN
                            if TypeFirma = 'sign_limp' then begin
                                RecImagenesyTexto.FirmaLimpiador.CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeFirma = 'sign_val' then begin
                                RecImagenesyTexto.FirmaValidador.CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            RecImagenesyTexto.Modify();
                            CurrPage.update;
                            Message(Text001);
                        end
                        else begin

                            if TypeFirma = 'sign_limp' then begin
                                RecImagenesyTexto.NMov := NMov;
                                RecImagenesyTexto.FirmaLimpiador.CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeFirma = 'sign_val' then begin
                                RecImagenesyTexto.NMov := NMov;
                                RecImagenesyTexto.FirmaValidador.CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            RecImagenesyTexto.Insert();
                            CurrPage.update;
                            Message(Text001);
                        end;
                    end;



                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Clear")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    CurrPage.Do_SignaturePad.ClearPad();
                end;
            }
            action("Undo")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                begin
                    CurrPage.Do_SignaturePad.Undo();
                end;
            }

            action("Save Signature")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction()
                var
                begin
                    CurrPage.Do_SignaturePad.SaveSignature();
                    CurrPage.Update(false);
                end;
            }

        }
    }

    var
        PostedShipmentNo: Code[20];
        ProductCode: Code[20];
        DocumentCode: Code[20];
        TypeForm: Code[20];
        TypeIm: Text;
        NMov: Integer;
        TypeFirma: Text;

    procedure SetPostedShipmentNo(pcodePostedShipmentNo: Code[20])
    begin
        PostedShipmentNo := pcodePostedShipmentNo;
    end;

    procedure SetNMov(VarNMov: Integer; VarTypeFirma: Text)
    begin
        NMov := VarNMov;
        TypeFirma := VarTypeFirma;
    end;
}