table 50093 "Solicitud Re-impresion"
{

    Caption = 'Print Request';

    fields
    {
        field(10; No; Code[20])
        {
            Caption = 'Proposal number';
            Description = 'Proposal number';
        }
        field(20; Date; Date)
        {
            Caption = 'Date';
            Description = 'Date';
        }
        field(30; "Approval Date"; Date)
        {
            Caption = 'Approval Date';
            Description = 'Approval Date';
        }
        field(35; "Rejection Date"; Date)
        {
            Caption = 'Rejection Date';
            Description = 'Rejection Date';
        }
        field(40; "Athorized by"; Code[50])
        {
            Caption = 'Authorized by';
        }
        field(45; "Rejected by"; Code[50])
        {
            Caption = 'Rejected by';
        }
        field(50; "User ID"; Code[50])
        {
            Caption = 'User ID';
        }
        field(60; Observations; Text[250])
        {
            Caption = 'Work Description';
        }
        field(80; Status; Enum "Reprint Request Status")
        {
            Caption = 'Status';

        }
        field(81; "Motivo rechazado"; Text[100])
        {
            Caption = 'Reason rejected';
        }
        field(82; Producto; Code[20])
        {
            Caption = 'Item';
            TableRelation = Item;
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';

            // trigger OnValidate()
            // begin
            //     "Etiquetas impresas" := RecuperarEtiquetasImpresas;
            // end;

        }
        field(83; Lote; Code[20])
        {
            Caption = 'Lot';
            TableRelation = "Lot No. Information"."Lot No." WHERE("Item No." = FIELD(Producto),
                                                                   "Variant Code" = FIELD(Variante));
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';

            // trigger OnValidate()
            // begin
            //     "Etiquetas impresas" := RecuperarEtiquetasImpresas;
            //     IF LotNoInformation.GET(Producto, Variante, Lote) THEN BEGIN
            //         "Etiquetas lote" := LotNoInformation."Nº Envases muestra";
            //         //-170
            //         "Fecha movimiento" := LotNoInformation."Entry Date";
            //         "Fecha Retest" := LotNoInformation."Retest Date";
            //         //+170
            //         //-182
            //         "Estado lote" := LotNoInformation.Status;
            //         //+182
            //     END;
            // end;
        }
        field(84; "Descripción"; Text[50])
        {
            // CalcFormula = Lookup(Item.Description WHERE("No." = FIELD(Producto)));
            Caption = 'Description';
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(85; Variante; Code[20])
        {
            Caption = 'Variant';
            Description = '276';
            // TableRelation = "Item Variant".Code WHERE("Item No." = FIELD(Producto));
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';

            // trigger OnValidate()
            // begin
            //     "Etiquetas impresas" := RecuperarEtiquetasImpresas;
            // end;
        }
        field(86; "Modelo etiqueta"; Code[200])
        {
            Caption = 'Label model';
            //TableRelation = "Miscelánea códigos".Código WHERE (Tipo=CONST("Formato etiqueta"));
            TableRelation = "Label Format".Code;


            // trigger OnValidate()
            // begin
            //     "Etiquetas impresas" := RecuperarEtiquetasImpresas;
            // end;
        }
        field(87; "Etiquetas impresas"; Integer)
        {
            Caption = 'Labels printed';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(88; "Etiquetas solicitadas"; Integer)
        {
            Caption = 'Requested labels';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(89; "Etiquetas lote"; Integer)
        {
            Caption = 'Lot labels';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(90; Solicitante; Code[50])
        {
            Caption = 'Applicant';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(91; "Fecha movimiento"; Date)
        {
            Caption = 'Mov Date';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(92; "Fecha Retest"; Date)
        {
            Caption = 'Retest Date';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(93; "Estado lote"; Code[20])
        {
            Caption = 'Lot Status';
            ObsoleteState = Removed;
            ObsoleteReason = 'Moved to line table.';
        }
        field(94; "Source Table ID"; Integer)
        {
            Caption = 'Source Table ID';
            // Ejemplo: DATABASE::"Etiqueta Tabla 1"
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        InventorySetup: Record 313;
        NoSeries: Record 308;
        NoSeriesManagement: Codeunit 396;
    begin
        IF No = '' THEN BEGIN
            InventorySetup.GET;
            InventorySetup.TESTFIELD("Nº serie reimpresión etiquetas");
            NoSeries.GET(InventorySetup."Nº serie reimpresión etiquetas");
            No := NoSeriesManagement.GetNextNo(NoSeries.Code, WORKDATE, TRUE)
        END;
        InitRecord;
    end;

    var
        LotNoInformation: Record 6505;

    local procedure InitRecord()
    begin
        Date := WORKDATE;
        "User ID" := USERID;
    end;

    // local procedure RecuperarEtiquetasImpresas() intImpresiones: Integer
    // var
    //     Impresionetiquetas: Record 50009;
    // begin
    //     intImpresiones := 0;
    //     Impresionetiquetas.RESET;
    //     Impresionetiquetas.SETRANGE("No. producto", Producto);
    //     Impresionetiquetas.SETRANGE(Lote, Lote);
    //     Impresionetiquetas.SETRANGE(Variante, Variante);
    //     IF "Modelo etiqueta" <> '' THEN
    //         Impresionetiquetas.SETRANGE(Formato, "Modelo etiqueta");
    //     Impresionetiquetas.SETRANGE("No. etiqueta", '1');
    //     IF Impresionetiquetas.FINDSET THEN BEGIN
    //         REPEAT
    //             intImpresiones += Impresionetiquetas."Total etiquetas";
    //         UNTIL Impresionetiquetas.NEXT = 0;
    //     END;
    // end;
}

