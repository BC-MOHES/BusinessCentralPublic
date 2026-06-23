page 50193 "Líneas recepciones compra"
{
    // 233 21.12.20 VCC: Creación page.

    Caption = 'Purchase receipt lines';
    Editable = false;
    PageType = List;
    SourceTable = 121;
    SourceTableView = WHERE(Type = CONST(Item),
                            Quantity = FILTER(<> 0),
                            "Order No." = FILTER(<> ''));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; "Document No.")
                {
                    StyleExpr = 'Strong';
                    ToolTip = 'Especifica el número del documento correspondiente.';
                }
                field("Line No."; "Line No.")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ToolTip = 'Especifica el nombre del proveedor que envió los productos.';
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field(Type; Type)
                {
                    ToolTip = 'Especifica el tipo de línea.';
                }
                field("No."; "No.")
                {
                    ToolTip = 'Especifica el número de la entrada o el registro relacionado, según la serie numérica especificada.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ToolTip = 'Especifica la variante del producto que figura en la línea.';
                    Visible = false;
                }
                field(Description; Description)
                {
                    ToolTip = 'Especifica una descripción de las recepciones adicionales registradas.';
                }
                field("Currency Code"; "Currency Code")
                {
                    DrillDown = false;
                    Lookup = false;
                    ToolTip = 'Especifica la divisa usada en el movimiento.';
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    ToolTip = 'Especifica el código de dimensión del acceso directo 1, que es uno de los dos códigos de dimensión globales que se configuran en la ventana Configuración de contabilidad.';
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    ToolTip = 'Especifica el código de dimensión del acceso directo 2, que es uno de los dos códigos de dimensión globales que se configuran en la ventana Configuración de contabilidad.';
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ToolTip = 'Especifica el código de almacén donde quiere que se guarden los productos recibidos.';
                    Visible = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Especifica cómo se mide cada unidad del producto o el recurso, por ejemplo, en piezas u horas. De forma predeterminada, se inserta el valor en el campo Unidad de medida base de la ficha de producto o recurso.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ToolTip = 'Especifica el nombre de la unidad de medida del producto o recurso, como la unidad o la hora.';
                    Visible = false;
                }
                field("Appl.-to Item Entry"; "Appl.-to Item Entry")
                {
                    ToolTip = 'Especifica el número del movimiento de producto en el que se liquida la línea de documento o diario.';
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ToolTip = 'Especifica la cantidad del producto en la línea.';
                }
                field("Job No."; "Job No.")
                {
                    ToolTip = 'Especifica el número del proyecto relacionado.';
                    Visible = false;
                }
                field("Prod. Order No."; "Prod. Order No.")
                {
                    ToolTip = 'Especifica el número de la orden de producción relacionada.';
                    Visible = false;
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ToolTip = 'Permite especificar la fecha en que se espera que los productos estén disponibles en su almacén. Si deja el campo vacío, se calculará de la siguiente manera: Fecha de recepción planificada + Plazo de seguridad + Tiempo de manipulación en almacén de entrada = Fecha de recepción esperada.';
                    Visible = false;
                }
                field("Quantity Invoiced"; "Quantity Invoiced")
                {
                    ToolTip = 'Especifica cuántas unidades del producto que figura en la línea se han registrado como facturadas.';
                }
                field("Qty. Rcd. Not Invoiced"; "Qty. Rcd. Not Invoiced")
                {
                    ToolTip = 'Especifica la cantidad del producto recibido que se registró como recibida, pero que aún no se registró como facturada.';
                }
                field("Order No."; "Order No.")
                {

                    trigger OnValidate()
                    begin
                        //MOEHS UPGRADE
                    end;
                }
                field("Order Line No."; "Order Line No.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart("Links"; Links)
            {
                Visible = false;
            }
            systempart("Notes"; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {

            group("Line")
            {
                Caption = 'Line';
                Image = Line;

                action("Show Document")
                {
                    Caption = 'Show Document';
                    Image = View;
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'Permite abrir el documento en el que está la línea seleccionada.';
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;


                    trigger OnAction()
                    begin
                        PurchRcptHeader.GET("Document No.");
                        PAGE.RUN(PAGE::"Posted Purchase Receipt", PurchRcptHeader);
                    end;
                }
                action(Dimensions)
                {
                    AccessByPermission = TableData 348 = R;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Shift+Ctrl+D';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';

                    trigger OnAction()
                    begin
                        ShowDimensions;
                    end;
                }
                action("Item &Tracking Entries")
                {
                    Caption = 'Item &Tracking Entries';
                    Image = ItemTrackingLedger;
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ToolTip = 'Permite ver los números de serie o de lote que se asignan a los productos.';

                    trigger OnAction()
                    begin
                        ShowItemTrackingLines;
                    end;
                }
            }


            action("Corregir entrada")
            {
                Caption = 'Correct entry';
                Image = UndoShipment;
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;


                trigger OnAction()
                var
                    PurchRcptLine: Record 121;
                    NoAlbaran: Code[20];
                    NoLinea: Integer;
                    Recepciones2: Page 50194;
                begin
                    CurrPage.SETSELECTIONFILTER(PurchRcptLine);
                    IF PurchRcptLine.FINDSET THEN BEGIN
                        NoAlbaran := PurchRcptLine."Document No.";
                        NoLinea := PurchRcptLine."Line No.";
                        PurchRcptLine.RESET;
                        PurchRcptLine.SETRANGE("Document No.", NoAlbaran);
                        PurchRcptLine.SETRANGE("Line No.", NoLinea);
                        Recepciones2.LOOKUPMODE := TRUE;
                        Recepciones2.SETTABLEVIEW := PurchRcptLine;
                        IF Recepciones2.RUNMODAL <> ACTION::LookupOK THEN
                            EXIT;
                        CurrPage.CLOSE;
                    END;
                end;
            }

        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        PurchRcptLine: Record 121;
        Recepciones2: Page 50194;
    begin
    end;

    var
        PurchHeader: Record 38;
        PurchRcptHeader: Record 120;
        TempPurchRcptLine: Record 121 temporary;
        GetReceipts: Codeunit 74;
        [InDataSet]
        DocumentNoHideValue: Boolean;

    procedure SetPurchHeader(var PurchHeader2: Record 38)
    begin
        PurchHeader.GET(PurchHeader2."Document Type", PurchHeader2."No.");
        PurchHeader.TESTFIELD("Document Type", PurchHeader."Document Type"::Invoice);
    end;

    local procedure IsFirstDocLine(): Boolean
    var
        PurchRcptLine: Record 121;
    begin
        TempPurchRcptLine.RESET;
        TempPurchRcptLine.COPYFILTERS(Rec);
        TempPurchRcptLine.SETRANGE("Document No.", "Document No.");
        IF NOT TempPurchRcptLine.FINDFIRST THEN BEGIN
            PurchRcptLine.COPYFILTERS(Rec);
            PurchRcptLine.SETRANGE("Document No.", "Document No.");
            PurchRcptLine.SETFILTER("Qty. Rcd. Not Invoiced", '<>0');
            IF PurchRcptLine.FINDFIRST THEN BEGIN
                TempPurchRcptLine := PurchRcptLine;
                TempPurchRcptLine.INSERT;
            END;
        END;
        IF "Line No." = TempPurchRcptLine."Line No." THEN
            EXIT(TRUE);
    end;

    local procedure DocumentNoOnFormat()
    begin
        IF NOT IsFirstDocLine THEN
            DocumentNoHideValue := TRUE;
    end;

    procedure GetResult(var PurchRcptLine: Record 121)
    begin
        CurrPage.SETSELECTIONFILTER(PurchRcptLine);
    end;
}

