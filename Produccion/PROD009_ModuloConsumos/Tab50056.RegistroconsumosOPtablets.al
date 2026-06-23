table 50056 "Registro consumos O.P tablets"
{
    Caption = 'Production Order tablets consumption record';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Simulated,Planned,Firm Planned,Released,Finished';
            OptionMembers = Simulated,Planned,"Firm Planned",Released,Finished;
        }
        field(2; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            //TableRelation = "Production Order"."No." WHERE(Status = FIELD(Status));
            trigger OnValidate()
            var
            begin
                Status := Status::Released;
                "Prod. Order Line No." := 10000;
            end;
        }
        field(3; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
            //TableRelation = "Prod. Order Line"."Line No." WHERE(Status = FIELD(Status),
            //                                                     "Prod. Order No." = FIELD("Prod. Order No."));
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            //TableRelation = Item WHERE(Type = CONST(Inventory));

            trigger OnValidate()
            var

            begin
            end;
        }
        field(12; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            //TableRelation = "Item Unit of Measure".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(14; Quantity; Decimal)
        {
            Caption = 'Quantity';
            Description = '294';
            trigger OnValidate()
            var
                ConsumosDisponibles: record "Consumos disponibles O.P";
                ProdOrderComponent: record "Prod. Order Component";
                Text001: Label 'The consumption required for Production Order will be exceeded: %1';
            begin
                ConsumosDisponibles.RESET;
                ConsumosDisponibles.SETRANGE(Status, Status);
                ConsumosDisponibles.SETRANGE("Prod. Order No.", "Prod. Order No.");
                ConsumosDisponibles.SETRANGE("Prod. Order Line No.", "Prod. Order Line No.");
                ConsumosDisponibles.SETRANGE("Item No.", "Item No.");
                ConsumosDisponibles.SETRANGE(Position, Position);
                ConsumosDisponibles.SETRANGE("Lot No.", "Lot No.");
                ConsumosDisponibles.FINDFIRST;
                IF Quantity > ConsumosDisponibles."Cantidad pendiente" THEN
                    TESTFIELD(Quantity, ConsumosDisponibles."Cantidad pendiente");

                ProdOrderComponent.GET(ConsumosDisponibles.Status, ConsumosDisponibles."Prod. Order No.", ConsumosDisponibles."Prod. Order Line No.", ConsumosDisponibles."Line No.");

                IF Quantity > ProdOrderComponent."Expected Quantity" THEN
                    MESSAGE(STRSUBSTNO(Text001, ProdOrderComponent."Expected Quantity"));
            end;
        }
        field(15; Position; Code[10])
        {
            Caption = 'Position';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            //TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));


        }
        field(30; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            //TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(31; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            trigger OnValidate()
            var
                ConsumosDisponibles: record "Consumos disponibles O.P";
                ConsumosDisponiblesAnterior: record "Consumos disponibles O.P";
                RegistroconsumosOPtablets: record "Registro consumos O.P tablets";
                CdadAnteriorPos1: decimal;
                Historicoregistroconsumos: record "Historico registro consumos";
                blnPreConsumo: Boolean;
                ProdOrderComponent: record "Prod. Order Component";
                Text50000: Label 'Must consume position %1 completely first.';
                Text001: Label 'There are unverified pre-consumptions for position %1';
                Text002: Label 'There are pre-consumptions of position %1 that have not been fully consumed.';
            begin
                //-263
                ConsumosDisponibles.RESET;
                ConsumosDisponibles.SETRANGE(Status, Status);
                ConsumosDisponibles.SETRANGE("Prod. Order No.", "Prod. Order No.");
                ConsumosDisponibles.SETRANGE("Prod. Order Line No.", "Prod. Order Line No.");
                ConsumosDisponibles.SETRANGE("Item No.", "Item No.");
                ConsumosDisponibles.SETRANGE(Position, Position);
                ConsumosDisponibles.SETRANGE("Lot No.", "Lot No.");
                ConsumosDisponibles.FINDFIRST;

                ConsumosDisponibles.TESTFIELD("Cantidad pendiente");


                //Si aun existe anterior (porque tiene cantidad pendiente) comprobar que tiene la línea insertada por lo pendiente.
                //-265
                //CdadAnterior := 0;
                blnPreConsumo := FALSE;
                IF ConsumosDisponibles.Position2 <> '' THEN BEGIN
                    ConsumosDisponiblesAnterior.RESET;
                    ConsumosDisponiblesAnterior.SETRANGE(Status, ConsumosDisponibles.Status);
                    ConsumosDisponiblesAnterior.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                    ConsumosDisponiblesAnterior.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                    ConsumosDisponiblesAnterior.SETFILTER(NumPos, '<%1', ConsumosDisponibles.NumPos);
                    ConsumosDisponiblesAnterior.SETRANGE(Leído, FALSE);
                    IF ConsumosDisponiblesAnterior.FINDLAST THEN
                        blnPreConsumo := TRUE;
                END;

                IF NOT blnPreConsumo THEN BEGIN
                    CdadAnteriorPos1 := 0;
                    //+265
                    ConsumosDisponiblesAnterior.RESET;
                    ConsumosDisponiblesAnterior.SETRANGE(Status, ConsumosDisponibles.Status);
                    ConsumosDisponiblesAnterior.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                    ConsumosDisponiblesAnterior.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                    //-256
                    //ConsumosDisponiblesAnterior.SETFILTER(Position,'<%1',ConsumosDisponibles.Position);
                    ConsumosDisponiblesAnterior.SETFILTER(NumPos, '<%1', ConsumosDisponibles.NumPos);
                    //+256
                    //ConsumosDisponibles.SETRANGE(Leído,FALSE);
                    IF ConsumosDisponiblesAnterior.FINDLAST THEN BEGIN
                        Historicoregistroconsumos.RESET;
                        Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponiblesAnterior.Status);
                        Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponiblesAnterior."Prod. Order No.");
                        Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponiblesAnterior."Prod. Order Line No.");
                        //-->INTERNA015
                        // Historicoregistroconsumos.SETRANGE("Line No.", ConsumosDisponiblesAnterior."Line No.");
                        //<--INTERNA015
                        Historicoregistroconsumos.SETRANGE("Item No.", ConsumosDisponiblesAnterior."Item No.");
                        Historicoregistroconsumos.SETRANGE(Position, ConsumosDisponiblesAnterior.Position);
                        IF Historicoregistroconsumos.FINDFIRST THEN BEGIN
                            REPEAT
                                CdadAnteriorPos1 += Historicoregistroconsumos.Quantity;
                            UNTIL Historicoregistroconsumos.NEXT = 0;
                        END;
                        //-xx
                        //IF CdadAnterior <> ConsumosDisponiblesAnterior."Cantidad pendiente" THEN
                        //  ERROR(Text50000,ConsumosDisponiblesAnterior.Position);
                        //-308
                        //IF CdadAnteriorPos1 < ConsumosDisponiblesAnterior."Cantidad OP" THEN

                        //VCC 150224
                        // If ConsumosDisponiblesAnterior."Cantidad pendiente" <> 0 then begin
                        //     IF (CdadAnteriorPos1 + ConsumosDisponiblesAnterior."Cantidad devuleta") < ConsumosDisponiblesAnterior."Cantidad OP" THEN
                        //         //+308
                        //         ERROR(Text50000, ConsumosDisponiblesAnterior.Position);
                        // end;
                        If ConsumosDisponiblesAnterior."Cantidad pendiente" <> 0 then begin
                            ProdOrderComponent.GET(ConsumosDisponiblesAnterior.Status, ConsumosDisponiblesAnterior."Prod. Order No.", ConsumosDisponiblesAnterior."Prod. Order Line No.", ConsumosDisponiblesAnterior."Line No.");
                            IF CdadAnteriorPos1 + ConsumosDisponiblesAnterior."Cantidad devuleta" < ProdOrderComponent."Expected Qty. (Base)" THEN
                                ERROR(Text50000, ConsumosDisponiblesAnterior.Position);
                        END;
                        //VCC150224
                        //+xx
                        //-265
                        Historicoregistroconsumos.RESET;
                        Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponiblesAnterior.Status);
                        Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponiblesAnterior."Prod. Order No.");
                        Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponiblesAnterior."Prod. Order Line No.");
                        Historicoregistroconsumos.SETRANGE("Line No.", ConsumosDisponiblesAnterior."Line No.");
                        //Historicoregistroconsumos.SETRANGE("Item No.",ConsumosDisponiblesAnterior."Item No.");
                        Historicoregistroconsumos.SETRANGE("Position2", ConsumosDisponiblesAnterior.Position);
                        Historicoregistroconsumos.SETRANGE(Preconsumo, TRUE);
                        Historicoregistroconsumos.SETRANGE(Verificado, FALSE);
                        IF Historicoregistroconsumos.FINDFIRST THEN
                            ERROR(STRSUBSTNO(Text001, FORMAT(Historicoregistroconsumos.Position)));
                        //+265
                    END ELSE BEGIN
                        //buscar si algo de posición 2 anterior sin verificar
                        //-265
                        Historicoregistroconsumos.RESET;
                        Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponibles.Status);
                        Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                        Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                        Historicoregistroconsumos.SETFILTER(NumPos2, '<%1', ConsumosDisponibles.NumPos);
                        Historicoregistroconsumos.SETRANGE(Preconsumo, TRUE);
                        Historicoregistroconsumos.SETRANGE(Verificado, FALSE);
                        IF Historicoregistroconsumos.FINDFIRST THEN
                            ERROR(STRSUBSTNO(Text001, FORMAT(Historicoregistroconsumos.Position)));

                        //bucar si hay un preconsumo anterior verificado y sin terminar
                        Historicoregistroconsumos.RESET;
                        Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponibles.Status);
                        Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                        Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                        Historicoregistroconsumos.SETFILTER(NumPos2, '<%1', ConsumosDisponibles.NumPos);
                        Historicoregistroconsumos.SETRANGE(Preconsumo, TRUE);
                        Historicoregistroconsumos.SETRANGE(Verificado, TRUE);
                        IF Historicoregistroconsumos.FINDLAST THEN BEGIN
                            IF ConsumosDisponiblesAnterior.GET(Historicoregistroconsumos.Status, Historicoregistroconsumos."Prod. Order No.", Historicoregistroconsumos."Prod. Order Line No.", Historicoregistroconsumos."Line No.",
                                Historicoregistroconsumos."Item No.", Historicoregistroconsumos."Lot No.", Historicoregistroconsumos.NumPos) THEN BEGIN
                                IF ConsumosDisponiblesAnterior."Cantidad pendiente" <> 0 THEN
                                    ERROR(STRSUBSTNO(Text002, FORMAT(Historicoregistroconsumos.Position)));
                            END;
                        END;
                        //+265

                    END;
                    //-265
                END ELSE BEGIN
                    CdadAnteriorPos1 := 0;
                    Historicoregistroconsumos.RESET;
                    Historicoregistroconsumos.SETRANGE(Status, ConsumosDisponibles.Status);
                    Historicoregistroconsumos.SETRANGE("Prod. Order No.", ConsumosDisponibles."Prod. Order No.");
                    Historicoregistroconsumos.SETRANGE("Prod. Order Line No.", ConsumosDisponibles."Prod. Order Line No.");
                    Historicoregistroconsumos.SETRANGE(Position, ConsumosDisponibles.Position2);
                    Historicoregistroconsumos.SETFILTER("Line No.", '<>%1', ConsumosDisponibles."Line No.");
                    IF Historicoregistroconsumos.FINDFIRST THEN BEGIN
                        REPEAT
                            CdadAnteriorPos1 += Historicoregistroconsumos.Quantity;
                        UNTIL Historicoregistroconsumos.NEXT = 0;
                        ProdOrderComponent.GET(Historicoregistroconsumos.Status, Historicoregistroconsumos."Prod. Order No.", Historicoregistroconsumos."Prod. Order Line No.", Historicoregistroconsumos."Line No.");
                        IF CdadAnteriorPos1 < ProdOrderComponent."Expected Qty. (Base)" THEN
                            ERROR(Text50000, ConsumosDisponiblesAnterior.Position);
                    END ELSE
                        ERROR(Text50000, ConsumosDisponiblesAnterior.Position);
                END;
                //+265
                "Line No." := ConsumosDisponibles."Line No.";
                Quantity := ConsumosDisponibles."Cantidad pendiente";


                //asignar Nº entrada
                RegistroconsumosOPtablets.RESET;
                RegistroconsumosOPtablets.SETRANGE(Status, Status);
                RegistroconsumosOPtablets.SETRANGE("Prod. Order No.", "Prod. Order No.");
                RegistroconsumosOPtablets.SETRANGE("Prod. Order Line No.", "Prod. Order Line No.");
                RegistroconsumosOPtablets.SETRANGE("Line No.", "Line No.");
                RegistroconsumosOPtablets.SETRANGE("Lot No.", "Lot No.");
                IF RegistroconsumosOPtablets.FINDLAST THEN
                    "Nº entrada" := RegistroconsumosOPtablets."Nº entrada" + 1
                ELSE
                    "Nº entrada" := 1;

                //-256
                "Position2" := ConsumosDisponibles.Position2;
                NumPos := ConsumosDisponibles.NumPos;
                NumPos2 := ConsumosDisponibles.NumPos2;
                IF blnPreConsumo THEN
                    Preconsumo := TRUE;
                //+256

                //Actualizar leído
                ConsumosDisponibles.Leído := TRUE;
                ConsumosDisponibles.MODIFY;
                //+263
            end;
        }
        field(32; "Nº entrada"; Integer)
        {
            Caption = 'Entry No.';
        }

        field(35; Position2; Code[10])
        {
            Caption = 'Position2';

        }
        field(36; Preconsumo; Boolean)
        {
            Caption = 'Preconsumption';

        }
        field(38; NumPos; Integer)
        {
            Caption = 'NumPos';
        }
        field(39; NumPos2; Integer)
        {
            Caption = 'NumPos2';
        }
    }

    keys
    {
        key(Key1; Status, "Prod. Order No.", "Prod. Order Line No.", "Line No.", "Lot No.", "Nº entrada")

        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ConsumosDisponibles: record "Consumos disponibles O.P";
    begin
        IF Position <> '' THEN BEGIN
            ConsumosDisponibles.RESET;
            ConsumosDisponibles.SETRANGE(Status, Status);
            ConsumosDisponibles.SETRANGE("Prod. Order No.", "Prod. Order No.");
            ConsumosDisponibles.SETRANGE("Prod. Order Line No.", "Prod. Order Line No.");
            ConsumosDisponibles.SETRANGE("Item No.", "Item No.");
            ConsumosDisponibles.SETRANGE(Position, Position);
            ConsumosDisponibles.SETRANGE("Lot No.", "Lot No.");
            IF ConsumosDisponibles.FINDFIRST THEN BEGIN
                ConsumosDisponibles.Leído := FALSE;
                ConsumosDisponibles.MODIFY;
            END;
        END;
    end;
}
