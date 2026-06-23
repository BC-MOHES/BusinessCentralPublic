page 50298 "Descarga de cuba"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Descarga de cuba';
    SourceTable = "Descarga de Cuba";

    layout
    {
        area(Content)
        {
            group("Datos a rellenar")
            {
                field("NoProducto"; "No Producto")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("NoDocumento"; "No Documento")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Lot; Lot)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Proveedor"; Proveedor)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Transportista"; Transportista)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Nombre del chofer"; "Nombre del chófer")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field(DNI; DNI)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Fecha de descarga"; "Fecha y hora de descarga")
                {
                    ApplicationArea = All;
                }
                field("Fecha de salida"; "Fecha y hora de salida")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field(Destinatario; Destinatario)
                {
                    ApplicationArea = All;
                    Editable = true;
                    MultiLine = true;
                }
            }
            group("Matrículas")
            {
                field("Imagen Matricula vehículo"; "Imagen Matricula vehículo")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Matrícula vehículo"; "Matrícula vehículo")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Imagen Matricula cisterna"; "Imagen Matrícula cisterna")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Matrícula cisterna"; "Matrícula cisterna")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
            }

            group("Comprobaciones")
            {
                field(VarCertificadoLimpieza; VarCertificadoLimpieza)
                {
                    ApplicationArea = All;
                }
                field(VarRetirada; VarRetirada)
                {
                    ApplicationArea = All;
                }
                field(VarEpis; VarEpis)
                {
                    ApplicationArea = All;
                }
                field(VarMontaje; VarMontaje)
                {
                    ApplicationArea = All;
                }
                field(VarConexion; VarConexion)
                {
                    ApplicationArea = All;
                }
                field(VarBarandilla; VarBarandilla)
                {
                    ApplicationArea = All;
                }
                field(VarCapacidad; VarCapacidad)
                {
                    ApplicationArea = All;
                }
                field(VarApertura; VarApertura)
                {
                    ApplicationArea = All;
                }
                field(VarRepartidor; VarRepartidor)
                {
                    ApplicationArea = All;
                }
                field(VarMangueraCamion; VarMangueraCamion)
                {
                    ApplicationArea = All;
                }
                field(VarMangueraCuba; VarMangueraCuba)
                {
                    ApplicationArea = All;
                }
                field(VarInstalacion; VarInstalacion)
                {
                    ApplicationArea = All;
                }
                field(VarAbrirAgua; VarAbrirAgua)
                {
                    ApplicationArea = All;
                }
                field(VarSOP; VarSOP)
                {
                    ApplicationArea = All;
                }
            }
            group("Firmas")
            {
                Caption = 'Firmas comprobaciones';
                field("Firma almacén"; "Firma almacén")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Firma chófer"; "Firma chófer")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Fecha y hora comprobaciones"; "Fecha y hora comprobaciones")
                {
                    ApplicationArea = All;
                }
            }
            group("Modalidad de descarga")
            {
                field(VarModalidadDescarga; VarModalidadDescarga)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        if Rec.VarModalidadDescarga = Rec.VarModalidadDescarga::Presion then
                            BoolPresion := true
                        else begin
                            BoolPresion := false;
                            Rec.VarDescargaPresion := Rec.VarDescargaPresion::"N/A";
                            Rec.VarComprobarPresion := Rec.VarComprobarPresion::"N/A";
                        end;
                    end;
                }
                field(VarDescargaPresion; VarDescargaPresion)
                {
                    ApplicationArea = All;
                    Editable = BoolPresion;

                    trigger OnValidate()
                    begin
                        if Rec.VarDescargaPresion = Rec.VarDescargaPresion::Aire then
                            Message('En ningún caso descargar disolvente con presión de aire');
                    end;
                }
                field(VarComprobarPresion; VarComprobarPresion)
                {
                    ApplicationArea = All;
                    Editable = BoolPresion;

                    trigger OnValidate()
                    begin
                        if Rec.VarComprobarPresion = Rec.VarComprobarPresion::NO then
                            Message('En caso de que p>1.5 bar, parar y avisar al responsable');
                    end;
                }
            }
            group("Firmas modalidad de descarga")
            {

                field("Firma almacén mod descarga"; "Firma almacen mod descarga")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Firma chófer mod descarga"; "Firma chofer mod descarga")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Comprobacion finalizacion descarga")
            {
                field(VarCerrarAgua; VarCerrarAgua)
                {
                    ApplicationArea = All;
                }
                field(VarDesconexion; VarDesconexion)
                {
                    ApplicationArea = All;
                }
                field(VarCierre; VarCierre)
                {
                    ApplicationArea = All;
                }
            }
            group("Firmas finalizacion")
            {
                Caption = 'Firmas finalización descarga';
                field("Firma almacén finalizacion"; "Firma almacen finalizacion")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Firma chófer finalizacion"; "Firma chofer finalizacion")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Take Matricula vehículo")
            {
                ApplicationArea = All;
                Caption = 'Take Photo of Vehicle License Plate';
                Image = Camera;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    OCR: page "OCR";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(OCR);
                    OCR.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'im_v');
                    OCR.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Imagen Matrícula vehículo");
                        if ImagenesyTexto."Imagen Matrícula vehículo".HasValue() then begin
                            ImagenesyTexto."Imagen Matrícula vehículo".CreateInStream(Instream);
                            Rec."Imagen Matricula vehículo".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            //Rec."Imagen Matricula vehículo" := ImagenesyTexto."Imagen Matrícula vehículo";
                            Rec."Matrícula vehículo" := ImagenesyTexto."Matrícula vehículo";
                            Rec.Modify();
                        end;
                    end;
                    CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take Matricula cisterna")
            {
                ApplicationArea = All;
                Caption = 'Take Photo of Tanker License Plate';
                Image = Camera;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    OCR: page "OCR";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(OCR);
                    OCR.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'im_c');
                    OCR.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Imagen Matrícula cisterna");
                        if ImagenesyTexto."Imagen Matrícula cisterna".HasValue() then begin
                            ImagenesyTexto."Imagen Matrícula cisterna".CreateInStream(Instream);
                            Rec."Imagen Matrícula cisterna".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            Rec."Matrícula cisterna" := ImagenesyTexto."Matrícula cisterna";
                            Rec.Modify();
                        end;
                    end;
                    CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take firma almacén")
            {
                ApplicationArea = All;
                Caption = 'Make warehouse signature';
                Image = Comment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Pad";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(SignaturePad);
                    SignaturePad.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'sign_alm');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Firma almacén");
                        if ImagenesyTexto."Firma almacén".HasValue() then begin
                            ImagenesyTexto."Firma almacén".CreateInStream(Instream);
                            Rec."Firma almacén".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);

                            //Rec.Modify();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take firma chófer")
            {
                ApplicationArea = All;
                Caption = 'Make driver signature';
                Image = Comment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Pad";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(SignaturePad);
                    SignaturePad.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'sign_chof');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Firma chófer");
                        if ImagenesyTexto."Firma chófer".HasValue() then begin
                            ImagenesyTexto."Firma chófer".CreateInStream(Instream);
                            Rec."Firma chófer".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            Rec."Fecha y hora comprobaciones" := CurrentDateTime;
                            //Rec.Modify();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            //NUEVAS FIRMAS DE MODALIDAD DE DESCARGA Y FINALIZACION DESCARGA
            action("Take firma almacén modalidad")
            {
                ApplicationArea = All;
                Caption = 'Make warehouse signature modalidad descarga';
                Image = Comment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Pad";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(SignaturePad);
                    SignaturePad.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'sign_alm_mod');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Firma almacen mod");
                        if ImagenesyTexto."Firma almacen mod".HasValue() then begin
                            ImagenesyTexto."Firma almacen mod".CreateInStream(Instream);
                            Rec."Firma almacen mod descarga".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);

                            //Rec.Modify();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take firma chófer mod")
            {
                ApplicationArea = All;
                Caption = 'Make driver signature modalidad descarga';
                Image = Comment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Pad";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(SignaturePad);
                    SignaturePad.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'sign_chof_mod');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Firma chofer mod");
                        if ImagenesyTexto."Firma chofer mod".HasValue() then begin
                            ImagenesyTexto."Firma chofer mod".CreateInStream(Instream);
                            Rec."Firma chofer mod descarga".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            Rec."Fecha y hora mod. descarga" := CurrentDateTime;
                            //Rec.Modify();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take firma almacén finalizacion")
            {
                ApplicationArea = All;
                Caption = 'Make warehouse signature ending';
                Image = Comment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Pad";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(SignaturePad);
                    SignaturePad.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'sign_alm_fin');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Firma almacen finalizacion");
                        if ImagenesyTexto."Firma almacen finalizacion".HasValue() then begin
                            ImagenesyTexto."Firma almacen finalizacion".CreateInStream(Instream);
                            Rec."Firma almacen finalizacion".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);

                            //Rec.Modify();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Take firma chófer finalizacion")
            {
                ApplicationArea = All;
                Caption = 'Make driver signature modalidad descarga';
                Image = Comment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    SignaturePad: page "Signature Pad";
                    ImagenesyTexto: Record "Imagenes y Texto OCR";
                    Outstream: OutStream;
                    Instream: InStream;
                begin
                    Clear(SignaturePad);
                    SignaturePad.SetNProductAndTypeForm("No Producto", "No Documento", 'Form1', 'sign_chof_fin');
                    SignaturePad.RunModal();
                    if ImagenesyTexto.Get(Rec."No Producto", Rec."No Documento") then begin
                        ImagenesyTexto.CalcFields("Firma chofer finalizacion");
                        if ImagenesyTexto."Firma chofer finalizacion".HasValue() then begin
                            ImagenesyTexto."Firma chofer finalizacion".CreateInStream(Instream);
                            Rec."Firma chofer finalizacion".CreateOutStream(Outstream);
                            CopyStream(Outstream, Instream);
                            Rec."Fecha y hora finalizacion" := CurrentDateTime;
                            //Rec.Modify();
                        end;
                    end;
                    //CurrPage.Update();

                    //LUEGO AÑADIR LA PARTE DE TRAER DESDE LA TABLA DEL OCR LAS IMAGENES Y FIRMAS QUE NOS INTERESA
                end;
            }

            action("Generar Carta de Porte")
            {
                ApplicationArea = All;
                Caption = 'Generate Carta de Porte';
                Image = Report;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var

                begin
                    Rec.TestField("Fecha y hora de descarga");
                    //Rec.TestField("Fecha y hora de salida");
                    Rec.TestField("Firma almacén");
                    Rec.TestField("Firma chófer");
                    Rec.TestField("Matrícula cisterna");
                    Rec.TestField("Matrícula vehículo");
                    Rec.TestField("Nombre del chófer");
                    Rec.TestField(Proveedor);
                    Rec.TestField(Transportista);
                    Rec.TestField(DNI);
                    Report.Run(50044, true, true, Rec);
                end;
            }
            action("Generar Protocolo Descarga Cisternas")
            {
                ApplicationArea = All;
                Caption = 'Generate Protocolo Descarga Cisternas';
                Image = Report;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    RepDescargaCisterna: Report "Protocolo Descarga Cisternas";
                begin
                    //Rec.TestField("Fecha y hora de descarga");
                    //Rec.TestField("Fecha y hora de salida");
                    Rec.TestField("Firma almacén");
                    Rec.TestField("Firma chófer");
                    Rec.TestField("Firma almacen mod descarga");
                    Rec.TestField("Firma chofer mod descarga");
                    Rec.TestField("Firma almacen finalizacion");
                    Rec.TestField("Firma chofer finalizacion");
                    Rec.TestField("Matrícula cisterna");
                    Rec.TestField("Matrícula vehículo");
                    Rec.TestField("Nombre del chófer");
                    Rec.TestField(Proveedor);
                    Rec.TestField(Transportista);

                    //VALORES DE COMPROBACIONES
                    RepDescargaCisterna.SetValores(VarCertificadoLimpieza);
                    RepDescargaCisterna.SetValoresEPI(VarEpis);
                    RepDescargaCisterna.SetValoresMontaje(VarMontaje);
                    RepDescargaCisterna.SetValoresConexion(VarConexion);
                    RepDescargaCisterna.SetValoresBarandilla(VarBarandilla);
                    RepDescargaCisterna.SetValoresCapacidad(VarCapacidad);
                    RepDescargaCisterna.SetValoresApertura(VarApertura);
                    RepDescargaCisterna.SetValoresMangueraCamion(VarMangueraCamion);
                    RepDescargaCisterna.SetValoresMangueraCuba(VarMangueraCuba);
                    RepDescargaCisterna.SetValoresInstalacion(VarInstalacion);
                    RepDescargaCisterna.SetValoresAbrirAgua(VarAbrirAgua);
                    RepDescargaCisterna.SetValoresCerrarAgua(VarCerrarAgua);
                    RepDescargaCisterna.SetValoresDesconexion(VarDesconexion);
                    RepDescargaCisterna.SetValoresCierre(VarCierre);
                    RepDescargaCisterna.SetValoresRepartidor(VarRepartidor);
                    RepDescargaCisterna.SetValoresModDescarga(VarModalidadDescarga);
                    RepDescargaCisterna.SetValoresDescargaPresion(VarDescargaPresion);
                    RepDescargaCisterna.SetValoresComprobarPresion(VarComprobarPresion);
                    RepDescargaCisterna.SetValoresRetirada(VarRetirada);
                    RepDescargaCisterna.SetValoresSOP(VarSOP);




                    RepDescargaCisterna.SetTableView(Rec);
                    RepDescargaCisterna.Run();
                    //Report.Run(RepDescargaCisterna, true, true, Rec);
                end;
            }
        }
    }

    var
        ProductCode: Code[20];
        DocumentCode: Code[20];
        RecVendor: Code[20];

        BoolPresion: Boolean;
        RecLot: Code[20];

    trigger OnOpenPage()
    var
        Text001: Label 'You are going to modify existing data';
    begin
        Init();
        "No Producto" := ProductCode;
        "No Documento" := DocumentCode;
        Proveedor := RecVendor;
        Lot := RecLot;
        //"Fecha y hora de descarga" := CurrentDateTime;
        SetFilter("No Producto", ProductCode);
        SetFilter("No Documento", DocumentCode);

        //SI EXISTE, NO CREAR UNO NUEVO SI NO COGER LO QUE YA HAY PARA PODER HACER UNA MODIFICACIÓN.
        if Rec.Get(ProductCode, DocumentCode) then
            Message(Text001)
        else
            CurrPage.Update();
    end;

    procedure SetNoProductAndNoDocument(ProductCodeExt: Code[20]; DocumentCodeExt: Code[20]; Vendor: Code[20]; Lot: Code[20])
    begin
        ProductCode := ProductCodeExt;
        DocumentCode := DocumentCodeExt;
        RecVendor := Vendor;
        RecLot := Lot;
    end;
}