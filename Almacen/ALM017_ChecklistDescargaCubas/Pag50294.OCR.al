page 50294 "OCR"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Tasks;
    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;
    Editable = true;
    Permissions = tabledata "Sales Shipment Header" = m;

    layout
    {
        area(Content)
        {
            group(OCR_Control_3)
            {
                usercontrol(Do_OCR; OCR_Ctrl)
                {
                    ApplicationArea = All;
                    Visible = true;

                    //FUNCIÓN QUE TOME LA FOTO Y LA GUARDE

                    trigger OCRTaken(PhotoText: Text; Texto: Text)
                    var
                        SalesShipmentHeader: record "Sales Shipment Header";
                        Base64Convert: Codeunit "Base64 Convert";
                        Outstream: OutStream;
                        Aux1: Text;
                        Text001: Label 'Image has been saved';
                    begin
                        SalesShipmentHeader.Get(PostedShipmentNo);
                        SalesShipmentHeader."OCR Image".CreateOutStream(OutStream);
                        Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                        Aux1 := CopyStr(Texto, 2, StrLen(Texto) - 2);
                        SalesShipmentHeader."Texto OCR" := Aux1;
                        SalesShipmentHeader.Modify();
                        CurrPage.update;
                        Message(Text001);
                    end;

                    trigger OCRTakenPrueba(PhotoText: Text; Texto: Text)
                    var
                        RecImagenesyTexto: Record "Imagenes y Texto OCR";
                        Outstream: OutStream;
                        Base64Convert: Codeunit "Base64 Convert";
                        Aux1: Text;
                        Text001: Label 'Image has been saved';
                    begin
                        //SE PUEDE HACER COMO EL DE ARRIBA COGIENDO EL FORMULARIO QUE NOS INTERESA O COGIENDOLO DE LA TABLA --> ESTA ÚLTIMA PARA USARLO EN MÁS SITIOS
                        RecImagenesyTexto.Init();
                        IF RecImagenesyTexto.Get(ProductCode, DocumentCode) then BEGIN
                            if TypeIm = 'im_v' then begin
                                RecImagenesyTexto."Imagen Matrícula vehículo".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                                Aux1 := CopyStr(Texto, 2, StrLen(Texto) - 2);
                                RecImagenesyTexto."Matrícula vehículo" := Aux1;
                            end;
                            if TypeIm = 'im_c' then begin
                                RecImagenesyTexto."Imagen Matrícula cisterna".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                                Aux1 := CopyStr(Texto, 2, StrLen(Texto) - 2);
                                RecImagenesyTexto."Matrícula cisterna" := Aux1;
                            end;
                            RecImagenesyTexto.Modify();
                            CurrPage.update;
                            Message(Text001);
                        end
                        else begin

                            if TypeIm = 'im_v' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Imagen Matrícula vehículo".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                                Aux1 := CopyStr(Texto, 2, StrLen(Texto) - 2);
                                RecImagenesyTexto."Matrícula vehículo" := Aux1;
                            end;
                            if TypeIm = 'im_c' then begin
                                RecImagenesyTexto."No. producto" := ProductCode;
                                RecImagenesyTexto."No. documento" := DocumentCode;
                                RecImagenesyTexto."Tipo formulario" := TypeForm;
                                RecImagenesyTexto."Imagen Matrícula cisterna".CreateOutStream(Outstream);
                                Base64Convert.FromBase64(PhotoText.Remove(1, 22), Outstream);
                                Aux1 := CopyStr(Texto, 2, StrLen(Texto) - 2);
                                RecImagenesyTexto."Matrícula cisterna" := Aux1;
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
            // action("Save OCR")
            // {
            //     ApplicationArea = All;
            //     Promoted = true;
            //     CaptionML = ENU = 'Guardar OCR';
            //     Image = Picture;
            //     PromotedIsBig = true;
            //     trigger OnAction()
            //     begin
            //         CurrPage.Do_OCR.SaveOCR();
            //         CurrPage.Update(false);
            //     end;
            // }

            action("Save OCR Prueba")
            {
                ApplicationArea = All;
                Image = Picture;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Save OCR';

                trigger OnAction()
                begin
                    CurrPage.Do_OCR.SaveOCRPrueba();
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        PostedShipmentNo: Code[20];
        Name: Text;

        ProductCode: Code[20];
        DocumentCode: Code[20];
        TypeForm: Code[20];
        TypeIm: Text;

    procedure GetProductCode(): Code[20]
    begin
        exit(ProductCode);
    end;

    procedure GetTypeForm(): Code[20]
    begin
        exit(TypeForm);
    end;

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