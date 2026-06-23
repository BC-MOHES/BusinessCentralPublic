page 50103 "Recepciones 2"
{
    // 001 VCC Creación page
    // 165 12.05.20 VCC: Control iformaciónn envases y pallets en variante.
    // 297 09.06.21 VCC: Funciones para recuperar campos.

    Caption = 'Warehouse receipt line';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = 7317;

    layout
    {
        area(content)
        {
            group(Control1)
            {
                Caption = '';

                field("Source No."; "Source No.")
                {
                    Caption = 'Order No.';
                    Style = Strong;
                    StyleExpr = TRUE;
                    ApplicationArea = All;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                }
            }
            group(Control2)
            {
                Caption = '';
                field(Producto; "Item No." + '  ' + Description + ' ' + "Variant Code")
                {
                    ApplicationArea = All;

                }
                field(Fabricante; txtFabricante)
                {
                    Caption = 'Manufacturer';
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Dirección fabric."; txtDirFabricante)
                {
                    Caption = 'Address';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Proveedor; txtProveedor)
                {
                    Caption = 'Vendor';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Validacion1; Validacion1)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Validacion2; Validacion2)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Validacion3; Validacion3)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Validacion4; Validacion4)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
            }
            group(Control3)
            {
                Caption = '';
                field("Qty. to Receive"; "Qty. to Receive")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        Variante: Record 5401;
                        Text_001: Label 'Information missing Number of pallet containers in variant.';
                        Text_002: Label 'Information missing Quantity per packaging in variant.';
                    begin
                        IF "Variant Code" <> '' THEN BEGIN
                            IF Variante.GET("Item No.", "Variant Code") THEN BEGIN
                                IF Variante."Cdad. por envase" <> 0 THEN BEGIN
                                    Envases := ROUND("Qty. to Receive" / Variante."Cdad. por envase", 1, '>');
                                    IF Variante."Num. Env Pallet" <> 0 THEN
                                        Pallets := ROUND(Envases / Variante."Num. Env Pallet", 1, '>')
                                    ELSE BEGIN
                                        Pallets := 0;
                                        //-165
                                        ERROR(Text_001);
                                        //+165
                                    END;
                                END ELSE BEGIN
                                    Envases := 0;
                                    //-165
                                    ERROR(Text_002);
                                    //+165
                                END;
                            END;
                        END;
                        "No. pallets" := Pallets;
                    end;
                }
                field(Envases; Envases)
                {
                    Caption = 'Container';
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        "No. Etiquetas LIMS" := Envases;
                        "No. de Unidades" := Envases;
                    end;
                }
                field(Pallets; Pallets)
                {
                    Caption = 'Pallets';
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        "No. pallets" := Pallets;
                    end;
                }
                field(Validacion5; Validacion5)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Validacion6; Validacion6)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
                field(Validacion7; Validacion7)
                {
                    ApplicationArea = All;
                    Caption = '';
                }
            }
            group(Control4)
            {
                Caption = '';
                field(InspeccionEnvases; InspeccionEnvases)
                {
                    Caption = 'Inspection of transport, packaging, closures and seals';
                    ApplicationArea = All;
                    Editable = editableInspection;
                }
                field(CerificadoEnvases; CerificadoEnvases)
                {
                    Caption = 'Cleaning Certificate';
                    ApplicationArea = All;
                    Editable = editableCleaning;
                }

            }
            group(Control6)
            {
                Caption = '';
                Visible = VisibleConformeSpecs;
                field(ConformeSpecs; ConformeSpecs)
                {
                    Caption = 'In accordance with specifications';
                    ApplicationArea = All;
                }
            }
            group(Control5)
            {
                Caption = '';
                field(Observaciones; Observaciones)
                {
                    Caption = 'Observations';
                    MultiLine = true;
                    ApplicationArea = All;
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


                action("Ver pedido compra")
                {
                    ApplicationArea = All;
                    Image = "Order";
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page 50;
                    RunPageLink = "Document Type" = CONST(Order), "No." = FIELD("Source No.");
                    RunPageMode = View;
                    Caption = 'View purchase order';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        Variante: Record "Item Variant";
        Contact: Record "Manufacturer Moehs";
        Text_001: Label 'Manufacturer status:';
        VarItem: Record Item;
    begin
        IF NOT PurchaseHeader.GET("Source Subtype", "Source No.") THEN
            PurchaseHeader.INIT;
        txtProveedor := PurchaseHeader."Buy-from Vendor Name";

        IF PurchaseLine.GET("Source Subtype", "Source No.", "Source Line No.") THEN BEGIN
            IF (PurchaseLine."Manufacturer Code" <> '') AND Contact.GET(PurchaseLine."Manufacturer Code") THEN;
            IF (PurchaseLine."Manufacturer Code" <> '') AND ItemVendor.GET(PurchaseLine."Buy-from Vendor No.", PurchaseLine."No.", '', PurchaseLine."Manufacturer Code") THEN;
        END ELSE BEGIN
            Contact.INIT;
            ItemVendor.INIT;
        END;

        txtFabricante := Contact.Name + '  ' + Text_001 + FORMAT(ItemVendor."Manufacturer Status", 0, 0);
        txtDirFabricante := Contact.Address + ' ' + Contact."Address 2" + ' ' + Contact.City;



        IF "Variant Code" <> '' THEN BEGIN
            IF Variante.GET("Item No.", "Variant Code") THEN BEGIN
                IF Variante."Cdad. por envase" <> 0 THEN BEGIN
                    Envases := ROUND("Qty. to Receive" / Variante."Cdad. por envase", 1, '>');
                    IF Variante."Num. Env Pallet" <> 0 THEN
                        Pallets := ROUND(Envases / Variante."Num. Env Pallet", 1, '>')
                    ELSE
                        Pallets := 0;
                END ELSE
                    Envases := 0;

                IF Variante.Container = Variante.Container::BULK then begin
                    InspeccionEnvases := true;
                    editableCleaning := true;
                    editableInspection := false;
                end
                else begin
                    CerificadoEnvases := true;
                    editableInspection := true;
                    editableCleaning := false;
                end;

            END;
        END
        Else begin
            CerificadoEnvases := false;
            editableCleaning := true;
            editableInspection := true;
            InspeccionEnvases := false;
            ConformeSpecs := false;
        end;





    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        recAuditoriaMuestras: Record "Auditoría muestras";
        intNoMov: Integer;
        VarItem: Record Item;
    begin
        IF CloseAction = ACTION::LookupOK THEN BEGIN
            IF NOT Validacion1 OR NOT Validacion2 OR NOT Validacion3 OR
              NOT Validacion4 OR NOT Validacion5 OR NOT Validacion6 OR
              NOT Validacion7 OR NOT InspeccionEnvases OR NOT CerificadoEnvases THEN
                ERROR(Text001);
            // if VarItem.get(Rec."Item No.") then begin
            //     if VarItem."Clasificación" = VarItem."Clasificación"::SUM then begin
            //         IF NOT ConformeSpecs then
            //             Error(Text004);
            //     end;
            // end;
            IF Envases = 0 THEN
                ERROR(Text002);
            //registrar validaciones en auditoria muestras
            recAuditoriaMuestras.RESET;
            IF recAuditoriaMuestras.FINDLAST THEN
                intNoMov := recAuditoriaMuestras."Nº mov." + 1
            ELSE
                intNoMov := 1;
            recAuditoriaMuestras.INIT;
            recAuditoriaMuestras."Nº mov." := intNoMov;
            recAuditoriaMuestras."User ID" := USERID;
            recAuditoriaMuestras."Fecha/Hora registro" := CURRENTDATETIME;
            recAuditoriaMuestras.Producto := "Item No.";
            recAuditoriaMuestras.Variante := "Variant Code";
            recAuditoriaMuestras."Nº pedido compra" := "Source No.";
            recAuditoriaMuestras."Inspección envases" := TRUE;
            recAuditoriaMuestras."Certificado limpieza" := TRUE;
            recAuditoriaMuestras.INSERT;
            //Lanzar impresión de etiquetas
            COMMIT;

        END;
    end;

    trigger OnAfterGetCurrRecord()
    var
        VarItem: Record Item;
    begin
        if VarItem.get(Rec."Item No.") then begin
            if VarItem."Clasificación" = VarItem."Clasificación"::SUM then
                VisibleConformeSpecs := true
            else
                VisibleConformeSpecs := false;
        end;

        CurrPage.Update(false);
    end;

    var
        Envases: Integer;
        Validacion1: Boolean;
        Validacion2: Boolean;
        Validacion3: Boolean;
        Validacion4: Boolean;
        Validacion5: Boolean;
        Validacion6: Boolean;
        Validacion7: Boolean;
        Text001: Label 'You must confirm all validation checks';
        Text002: Label 'You must indicate the number of packaging.';
        Text004: Label 'You must confirm "In accordance with specifications" validation check';
        PurchaseHeader: Record 38;
        PurchaseLine: Record 39;
        Contact: Record "Manufacturer Moehs";
        Validacion8: Boolean;
        Text003: Label 'You must indicate the number of storage containers.';
        Pallets: Integer;
        ItemVendor: Record "Item Vendor Moehs";
        InspeccionEnvases: Boolean;
        CerificadoEnvases: Boolean;
        ConformeSpecs: Boolean;
        VisibleConformeSpecs: Boolean;
        txtFabricante: text;
        txtDirFabricante: text;
        txtProveedor: text;
        editableCleaning: Boolean;
        editableInspection: Boolean;

    procedure GetEnvases(): Integer
    begin
        EXIT(Envases);
    end;

    procedure GetPallets(): Integer
    begin
        EXIT(Pallets);
    end;

    procedure GetInspeccionEnvases(): Boolean
    begin
        //-297
        EXIT(InspeccionEnvases)
        //+297
    end;

    procedure GetCerificadoEnvases(): Boolean
    begin
        //-297
        EXIT(CerificadoEnvases);
        //+297
    end;

    procedure GetConformeSpecs(): Boolean
    begin
        //-297
        EXIT(ConformeSpecs);
        //+297
    end;

    procedure GetComentarios(): Text
    begin
        //-297
        EXIT(Observaciones);
        //+297
    end;
}

