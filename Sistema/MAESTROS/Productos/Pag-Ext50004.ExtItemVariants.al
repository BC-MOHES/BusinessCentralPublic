/// <summary>
/// PageExtension Ext Item Variants (ID 50004) extends Record Item Variants.
/// </summary>
pageextension 50004 "Ext Item Variants" extends "Item Variants"
{

    layout
    {
        addafter("Description 2")
        {
            field("Moehs Description"; "Moehs Description")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Container"; "Container")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Cdad. por envase"; "Cdad. por envase")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Cod. Envase Pack"; "Cod. Envase Pack")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Num. Env Pallet"; "Num. Env Pallet")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Cod. Envase Pallet"; "Cod. Envase Pallet")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Etiquetas por envase"; "Etiquetas por envase")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Etiquetas por embalaje"; "Etiquetas por embalaje")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Dias calculo"; "Dias calculo")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Nº CAS"; "Nº CAS")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Unidad de medida"; UOM)
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        addlast(Processing)
        {
            action("Copiar Variantes entre Empresas")
            {
                Image = Copy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Caption = 'Copy Variants between Companies';

                trigger OnAction()
                begin
                    CopyVariantIntercompany2;
                end;
            }
        }

    }
    var
        UOM: Code[20];
        Item: Record Item;

    trigger OnAfterGetRecord()
    begin
        if Item.get("Item No.") then
            UOM := Item."Base Unit of Measure";
    end;

    local procedure CopyVariantIntercompany2()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        recVariant: Record "Item Variant";
        TXT50002: Label 'Process completed successfully';

    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        CurrPage.SetSelectionFilter(recVariant);
        //Companies.setVariant(Code, "Item No.");
        Companies.setAllVariant(recVariant);
        Companies.SETTABLEVIEW(Company);
        Companies.RUNMODAL;
        MESSAGE(TXT50002);
        CurrPage.UPDATE;
    END;

    local procedure CopyVariantIntercompany()
    var
        Company: Record Company;
        Companies: Page Companies;
        ItemVariantOr: Record "Item Variant";
        ItemVariantDest: Record "Item Variant";
        TXT50000: Label 'Product %1 does not exist in company %2.';
        TXT50001: Label 'Product variants %1 to %2 companies will be copied. Continue?';
        TXT50002: Label 'Process completed successfully';
        TXT50003: TextConst ENU = '', ESP = '';
        TXT50004: Label 'No variants';
    begin
        //-001
        Company.RESET;
        // Company.MODIFYALL("Selected to copy Item",FALSE);
        COMMIT;

        Company.SETFILTER(Name, '<>%1', COMPANYNAME);
        IF NOT Company.ISEMPTY THEN BEGIN
            CLEAR(Companies);
            Companies.LOOKUPMODE(TRUE);
            Companies.EDITABLE(TRUE);
            // Companies.SetShowSelected(TRUE);
            Companies.SETTABLEVIEW(Company);
            IF Companies.RUNMODAL = ACTION::LookupOK THEN BEGIN
                Companies.GETRECORD(Company);
                // Company.SETRANGE("Selected to copy Item",TRUE);
                IF Company.FINDFIRST THEN
                    IF CONFIRM(TXT50001, TRUE, Rec."Item No.", Company.COUNT) THEN BEGIN
                        REPEAT
                            Item.RESET;
                            Item.CHANGECOMPANY(Company.Name);

                            Item.SETRANGE("No.", Rec."Item No.");
                            IF Item.ISEMPTY THEN
                                ERROR(STRSUBSTNO(TXT50000, Rec."Item No.", Company.Name));

                            // Variantes
                            ItemVariantOr.RESET;
                            ItemVariantOr.SETRANGE("Item No.", Rec."Item No.");
                            IF ItemVariantOr.FINDFIRST THEN BEGIN
                                REPEAT
                                    ItemVariantDest.CHANGECOMPANY(Company.Name);
                                    ItemVariantDest.INIT;
                                    ItemVariantDest.COPY(ItemVariantOr);
                                    //-151
                                    IF ItemVariantDest.INSERT THEN;
                                //IF NOT ItemVariantDest.INSERT THEN
                                //  ItemVariantDest.MODIFY;
                                //+151
                                UNTIL ItemVariantOr.NEXT = 0;
                            END ELSE
                                ERROR(TXT50004);
                        UNTIL Company.NEXT = 0;
                        MESSAGE(TXT50002);
                    END;
            END;
            // Company.MODIFYALL("Selected to copy Item",FALSE);
        END;
    end;
}
