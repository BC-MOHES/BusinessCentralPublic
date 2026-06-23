page 50117 "Estado Materiales"
{
    Caption = 'Estado Materiales';
    PageType = Card;
    //UsageCategory = Administration;
    layout
    {
        area(content)
        {
            group("Estado Materiales")
            {
                field(NumProducto; NumProducto)
                {
                    ApplicationArea = All;
                    Editable = true;
                    Lookup = true;
                    Caption = 'Item No.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemRec: Record Item;
                    begin
                        ItemRec.Reset();
                        if Page.RunModal(Page::"Item List", ItemRec) = Action::LookupOK then
                            NumProducto := ItemRec."No.";
                    end;

                    trigger OnValidate()
                    var
                        ItemRec: Record Item;
                    begin
                        NumLote := '';
                        IF NumProducto <> '' THEN
                            if NOT ItemRec.GET(NumProducto) then
                                Message(Text002); //ERROR(Text002);
                    end;
                }

                field(NumLote; NumLote)
                {
                    Caption = 'Lot No.';
                    Editable = true;
                    Lookup = true;
                    ApplicationArea = All;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        ItemIO: record "Inventory Overview"; //LotNoInformation: Record 6505; esta es la que se tendra que poner cuando hallan datos
                    begin
                        ItemIO.Reset();
                        if Page.RunModal(Page::"Consultas Inventario", ItemIO) = Action::LookupOK then
                            NumLote := ItemIO."Lot No.";
                    end;

                    trigger OnValidate()
                    Var
                        RecIO: record "Lot No. Information";
                    begin
                        if (NumProducto = '') then
                            Message(Text004);

                        if (NumLote <> '') then
                            WITH RecIO DO begin
                                SETCURRENTKEY("Lot No.");
                                SETRANGE("Lot No.", NumLote);
                                SETRANGE("Item No.", NumProducto);
                                IF NOT FINDSET then
                                    Message(Text003, NumLote);
                            end;
                    end;
                }
            }
        }
    }



    actions
    {
        area(processing)
        {

            action(Aceptar)
            {
                Caption = 'Accept';
                Image = NextSet;
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    InventoryOverviewRec: Record "Inventory Overview";
                    InventoryOverview: Page 50114;
                begin
                    if ((NumProducto = '') OR (NumLote = '')) then begin
                        Message(Text002); //ERROR(Text002);
                    end
                    else begin
                        InventoryOverviewRec.SETRANGE("Item No.", GetNoProducto());
                        InventoryOverviewRec.SETRANGE("Lot No.", GetNoLote());
                        InventoryOverview.SETTABLEVIEW(InventoryOverviewRec);
                        InventoryOverview.LOOKUPMODE := true;
                        InventoryOverview.RunModal();
                    end;
                end;
            }

            action(Limpiar)
            {
                Caption = 'Clean';
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text001: Label 'Are you sure to delete the product and lot number?';
                begin
                    if Confirm(Text001, false) then begin
                        NumProducto := '';
                        NumLote := '';
                    end;
                end;
            }


        }
    }



    var
        NumProducto: Code[20];
        NumLote: Code[20];
        Text001: Label 'Product number %1 does not exist.';
        Text002: Label 'The product number and lot number have not been reported.';
        Text003: Label 'Lot number %1 does not exist for that product.';
        Text004: Label 'A product number has not been reported.';


    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if (CloseAction = ACTION::LookupOK) AND ((NumProducto = '') OR (NumLote = '')) then
            ERROR(Text002);
    end;

    /// <summary>
    /// GetNoProducto.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetNoProducto(): Code[20]
    begin
        EXIT(NumProducto);
    end;

    /// <summary>
    /// GetNoLote.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetNoLote(): Code[20]
    begin
        EXIT(NumLote);
    end;
}
