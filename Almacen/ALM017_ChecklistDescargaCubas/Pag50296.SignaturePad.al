page 50296 "Signature Pad"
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
                        RecImagenesyTexto: Record "Imagenes y Texto OCR";
                        Outstream: OutStream;
                        Base64Convert: Codeunit "Base64 Convert";
                        Aux1: Text;
                        Text001: Label 'The signature has been saved';
                    begin
                        //SE PUEDE HACER COMO EL DE ARRIBA COGIENDO EL FORMULARIO QUE NOS INTERESA O COGIENDOLO DE LA TABLA --> ESTA ÚLTIMA PARA USARLO EN MÁS SITIOS
                        RecImagenesyTexto.Init();
                        IF RecImagenesyTexto.Get(ProductCode, DocumentCode) then BEGIN
                            if TypeIm = 'sign_alm' then begin
                                RecImagenesyTexto."Firma almacén".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_alm_mod' then begin
                                RecImagenesyTexto."Firma almacen mod".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_alm_fin' then begin
                                RecImagenesyTexto."Firma almacen finalizacion".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_chof' then begin
                                RecImagenesyTexto."Firma chófer".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_chof_mod' then begin
                                RecImagenesyTexto."Firma chofer mod".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_chof_fin' then begin
                                RecImagenesyTexto."Firma chofer finalizacion".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            RecImagenesyTexto.Modify();
                            CurrPage.update;
                            Message(Text001);
                        end
                        else begin

                            if TypeIm = 'sign_alm' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Firma almacén".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_alm_mod' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Firma almacen mod".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_alm_fin' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Firma almacen finalizacion".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_chof' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Firma chófer".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_chof_mod' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Firma chofer mod".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                            end;
                            if TypeIm = 'sign_chof_fin' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Firma chofer finalizacion".CreateOutStream(Outstream);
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
                Caption = 'Clear';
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
                Caption = 'Deshacer';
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
                Caption = 'Save Signature';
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

    procedure SetPostedShipmentNo(pcodePostedShipmentNo: Code[20])
    begin
        PostedShipmentNo := pcodePostedShipmentNo;
    end;

    procedure SetNProductAndTypeForm(ProductCodeExt: Code[20]; DocumentCodeExt: Code[20]; TypeFormExt: Code[20]; TypeVehiculoExt: Text)
    begin
        ProductCode := ProductCodeExt;
        DocumentCode := DocumentCodeExt;
        TypeForm := TypeFormExt;
        TypeIm := TypeVehiculoExt;
    end;
}