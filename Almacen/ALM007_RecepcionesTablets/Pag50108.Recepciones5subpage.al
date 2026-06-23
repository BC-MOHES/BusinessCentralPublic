page 50108 "Recepciones 5 subpage"
{
    // 016 25.01.19 VCC: Corrección al acalcular envases.
    // 313 30.08.21 VCC: Control Nº etiquetas modificadas manualmente en recepción tablets. Mensaje a usuario si modifica manual.

    Caption = 'Assigned Lots';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = 337;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Lot No."; "Lot No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Qty. to Handle (Base)"; "Qty. to Handle (Base)")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("No. envases"; "No. envases")
                {
                    Caption = 'Containers No.';
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        ReservationEntry: Record 337;
                        Text001: Label 'You have modified the number of containers according to the variants standard. Do you confirm that you want to continue?';
                    begin
                        //-313
                        IF CONFIRM(Text001, TRUE) THEN BEGIN
                            //+313
                            ReservationEntry.GET("Entry No.", Positive);
                            ReservationEntry."No. envases" := "No. envases";
                            ReservationEntry.MODIFY;
                            MODIFY;
                            COMMIT;
                            //-313
                        END ELSE
                            "No. envases" := xRec."No. envases";
                        //+313
                    end;
                }
                field("No. pallets"; "No. pallets")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    var
                        ReservationEntry: Record 337;
                        Text001: Label 'You have modified the number of pallets according to the variant standard. Do you confirm that you want to continue?';
                    begin
                        //-313
                        IF CONFIRM(Text001, TRUE) THEN BEGIN
                            //+313
                            ReservationEntry.GET("Entry No.", Positive);
                            ReservationEntry."No. pallets" := "No. pallets";
                            ReservationEntry.MODIFY;
                            MODIFY;
                            COMMIT;
                            //-313
                        END ELSE
                            "No. pallets" := xRec."No. pallets";
                        //+313
                    end;
                }
                field("Etiquetas envases"; "Etiquetas envases")
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnValidate()
                    var
                        ReservationEntry: Record 337;
                    begin
                        ReservationEntry.GET("Entry No.", Positive);
                        ReservationEntry."Etiquetas envases" := "Etiquetas envases";
                        ReservationEntry.MODIFY;
                        MODIFY;
                        COMMIT;
                    end;
                }
                field("Etiquetas pallets"; "Etiquetas pallets")
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnValidate()
                    var
                        ReservationEntry: Record 337;
                    begin
                        ReservationEntry.GET("Entry No.", Positive);
                        ReservationEntry."Etiquetas pallets" := "Etiquetas pallets";
                        ReservationEntry.MODIFY;
                        MODIFY;
                        COMMIT;
                    end;
                }

                field("Envases LIMS por"; "Envases LIMS por")
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnValidate()
                    var
                        ReservationEntry: Record 337;
                    begin
                        ReservationEntry.GET("Entry No.", Positive);
                        ReservationEntry."Envases LIMS por" := "Envases LIMS por";
                        ReservationEntry.MODIFY;
                        MODIFY;
                        COMMIT;
                    end;
                }

            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        Variante: Record 5401;
        ReservationEntry: Record 337;
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        // IF "Variant Code" <> '' THEN BEGIN
        //     IF Variante.GET("Item No.", "Variant Code") THEN BEGIN
        //         IF Variante."Cdad. por envase" <> 0 THEN BEGIN
        //             //-016
        //             //"No. envases" := ROUND("Qty. to Handle (Base)"/Variante."Cdad. por envase",1,'>');
        //             "No. envases" := ROUND(Quantity / Variante."Cdad. por envase", 1, '>');
        //             //WarehouseReceiptLine.SetRange("Source No.", Rec."Source ID");

        //             //NUEVA IMPLEMENTACIÓN
        //             //if WarehouseReceiptLine.FindLast() then
        //             //    "No. envases" := WarehouseReceiptLine."No. de Unidades";
        //             //+016
        //             IF Variante."Num. Env Pallet" <> 0 THEN
        //                 "No. pallets" := ROUND("No. envases" / Variante."Num. Env Pallet", 1, '>')
        //             else
        //                 "No. pallets" := 1;

        //             ReservationEntry.GET("Entry No.", Positive);
        //             ReservationEntry."No. envases" := VarEnvases;
        //             ReservationEntry."No. pallets" := VarPallets;
        //             ReservationEntry.MODIFY;
        //             COMMIT;
        //         END;

        //     END;
        // END;
        ReservationEntry.GET("Entry No.", Positive);
        ReservationEntry."No. envases" := VarEnvases;
        ReservationEntry."No. pallets" := VarPallets;
        ReservationEntry.MODIFY;

        // Rec."No. envases" := VarEnvases;
        // Rec."No. pallets" := VarPallets;
        // Rec."No. of Units" := VarUnits;
        // Rec.MODIFY;
        COMMIT;
    end;

    var
        VarEnvases: Integer;
        VarPallets: Integer;
        VarUnits: Integer;

    procedure SetRec(var ReservationEntry: Record 337)
    begin
        DELETEALL;
        IF ReservationEntry.FINDSET THEN
            REPEAT
                Rec := ReservationEntry;
                Rec."No. envases" := ReservationEntry."No. of Units";
                Rec."No. pallets" := VarPallets;
                INSERT;
            UNTIL ReservationEntry.NEXT = 0;
    end;

    procedure SetValores(Envases: Integer; Pallets: Integer)
    begin
        VarEnvases := Envases;
        VarPallets := Pallets;
    end;


    procedure GetRec(var PrmTempReservationEntryLotes: Record 337 temporary)
    begin
        RESET;
        IF FINDSET THEN
            REPEAT
                PrmTempReservationEntryLotes := Rec;
                PrmTempReservationEntryLotes.INSERT;
            UNTIL NEXT = 0;
    end;

    procedure GetCheck(var Correcto: Boolean)
    var
        InfoCompany: Record "Company Information";
    begin
        InfoCompany.get();
        if InfoCompany."Impr. Obligatoria Recepciones" = InfoCompany."Impr. Obligatoria Recepciones"::Yes then begin
            Correcto := false;
            if "Etiquetas envases" = true then
                Correcto := true
            else begin
                if "Etiquetas pallets" = true then
                    Correcto := true
                else
                    Correcto := false;
            end;
        end
        else
            Correcto := true;
    end;
}

