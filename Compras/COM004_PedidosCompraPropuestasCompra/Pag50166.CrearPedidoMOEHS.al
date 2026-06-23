page 50166 "Crear pedido MOEHS"
{
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Purchase Orders MOEHS";
    Caption = 'Create MOEHS order';
    // DelayedInsert = true;
    layout
    {
        area(Content)
        {
            group("Pedido Compra")
            {
                field("Nº producto"; "Item No.")
                {
                    ApplicationArea = All;
                    Editable = editablev;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Editable = editablev;
                }
                field("Nº Contrato"; "Contract No.")
                {
                    ApplicationArea = All;
                    Editable = editablev;
                }
                field("Cód. variante"; "Variant Code")
                {
                    ApplicationArea = All;
                    Editable = editablev;
                }
                field("Cód. almacén"; "Location Code")
                {
                    ApplicationArea = All;
                    Editable = editablev;
                }
                field("Cód. fabricante"; "Manufacturer Code")
                {
                    ApplicationArea = All;
                    Editable = editableContrato;
                }
                field("Nombre fabricante"; "Nombre fabricante")
                {
                    Editable = editableContrato;
                    ApplicationArea = All;
                }
                field("Compra a-Nº proveedor"; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Editable = editableContrato;
                }
                field("Nombre proveedor"; "Nombre proveedor")
                {
                    Editable = editableContrato;
                    ApplicationArea = All;
                }
                field("Fecha registro"; "Posting Date")
                {
                    ApplicationArea = All;
                }
                field(Cantidad; Quantity)
                {
                    ApplicationArea = All;
                    Editable = editablev;
                    // trigger OnValidate();
                    // begin
                    //     CurrPage.CLOSE;
                    // end;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AceptarPedido)
            {
                ApplicationArea = All;
                Caption = 'Accept Order';
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ItemVendor: Record "Item Vendor Moehs";
                begin
                    QuantityAvailable("Outstanding Quantity");
                    CurrPage.Close();
                    exit;
                end;
            }
        }
    }




    var
        g_codProducto: code[20];
        g_codVariante: code[10];
        g_decCantidad: Decimal;
        g_codPropuesta: code[20];
        g_recItem: Record Item;
        g_txtDesc: Text[100];
        editablev: Boolean;
        editableContrato: Boolean;
        varaux: Boolean;


    trigger OnOpenPage();
    BEGIN
        LockTable();
        if (varaux = false) then begin
            editablev := true;
            editableContrato := true;
        end
        else
            editablev := false;



    END;

    trigger OnClosePage();
    var
        MOEHS_005: Label 'The amount must be less than or equal to the outstanding amount of the Contract. Current Quantity %1 Quantity Contract %2.';
    BEGIN
        IF "Buy-from Vendor No." <> '' THEN BEGIN
            //VALIDATE("Item No.","Item No.");
            //VALIDATE("Variant Code","Variant Code");
            //-141
            IF Relacionado AND ("Outstanding Quantity" < Quantity) THEN BEGIN
                MESSAGE(MOEHS_005, Quantity, "Outstanding Quantity");

            END ELSE
                //+141
                VALIDATE(Quantity, Quantity);
        END;

        IF FINDSET THEN
            DELETE;
    END;

    trigger OnAfterGetRecord();
    var
        ItemVariant: record "Item Variant";
    begin
        g_txtDesc := '';
        IF g_recItem.GET("Item No.") THEN
            g_txtDesc := g_recItem.Description;

        IF "Variant Code" <> '' THEN BEGIN
            IF ItemVariant.GET("Item No.", "Variant Code") THEN
                g_txtDesc := ItemVariant.Description;
        END;
        if Rec.Relacionado = false then begin
            if (varaux = false) then begin
                editablev := true;
                editableContrato := true;
            end
            else begin
                editablev := false;
                editableContrato := true;
            end;
        end
        else begin
            editablev := false;
            editableContrato := false;
        end;
    end;

    local procedure SetDatos(Producto: code[20]; Variante: code[10]; Cantidad: decimal; Propuesta: code[20]);
    begin
        g_codProducto := Producto;
        g_codVariante := Variante;
        g_decCantidad := Cantidad;
        g_codPropuesta := Propuesta;
    end;

    procedure SetEditable(varbool: Boolean)
    begin
        varaux := varbool;
    end;

}