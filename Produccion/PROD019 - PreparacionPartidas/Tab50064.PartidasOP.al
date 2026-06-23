table 50064 "Partidas OP"
{
    // 245 05.02.21 VCC: Añadir código para limpiar Nº partida.
    // 274 22.03.21 VCC: Quitar DataPerCompany = No en tablas de partidas: 50063,50064,50065,50077
    Caption = 'Production Order Picking';

    fields
    {
        field(10; "Nº Partida"; Code[10])
        {
            Caption = 'Picking No.';
        }
        field(20; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            TableRelation = "Production Order"."No.";
        }
        field(30; Description; Text[50])
        {
            CalcFormula = Lookup("Production Order".Description WHERE("No." = FIELD("Prod. Order No.")));
            Caption = 'Description';
            FieldClass = FlowField;
        }
        field(40; "Description 2"; Text[50])
        {
            CalcFormula = Lookup("Production Order"."Description 2" WHERE("No." = FIELD("Prod. Order No.")));
            Caption = 'Description 2';
            FieldClass = FlowField;
        }
        field(50; "Source No."; Code[20])
        {
            CalcFormula = Lookup("Production Order"."Source No." WHERE("No." = FIELD("Prod. Order No.")));
            Caption = 'Source No.';
            FieldClass = FlowField;

            trigger OnValidate()
            var
                Item: Record 27;
                Family: Record 99000773;
                SalesHeader: Record 36;
            begin
            end;
        }
    }

    keys
    {
        key(Key1; "Nº Partida", "Prod. Order No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ProductionOrder: Record 5405;
    begin
        //-245
        ProductionOrder.RESET;
        ProductionOrder.SETRANGE("No.", "Prod. Order No.");
        IF ProductionOrder.FINDFIRST THEN BEGIN
            ProductionOrder."Nº Partida" := '';
            ProductionOrder.MODIFY;
        END;
        //+245
    end;

    trigger OnInsert()
    var

    begin
    end;
}

