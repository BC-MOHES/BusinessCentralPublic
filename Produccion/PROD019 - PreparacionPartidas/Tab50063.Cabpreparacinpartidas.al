table 50063 "Cab. preparación partidas"
{
    // 222 13.11.20 VCC: Añadir page en LookupPageID.
    // 245 05.02.21 VCC: Eliminar con validación.
    // 253 10.02.21 VCC: Añadir campo Completada.
    // 274 22.03.21 VCC: Quitar DataPerCompany = No en tablas de partidas: 50063,50064,50065,50077
    Caption = 'Picking Header';

    fields
    {
        field(10; "Nº Partida"; Code[10])
        {
            Caption = 'Picking No.';
        }
        field(30; Fecha; Date)
        {
            Caption = 'Date';
        }
        field(35; Usuario; Code[50])
        {
            Caption = 'User';
        }
        field(36; Completada; Boolean)
        {
            Caption = 'Completed';
        }
        field(20; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            FieldClass = FlowField;
            CalcFormula = Lookup("Partidas OP"."Prod. Order No." where("Nº Partida" = field("Nº Partida")));
        }
        field(37; Description; Text[50])
        {
            CalcFormula = Lookup("Production Order".Description WHERE("No." = FIELD("Prod. Order No.")));
            Caption = 'Description';
            FieldClass = FlowField;
        }

    }

    keys
    {
        key(Key1; "Nº Partida")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PartidasOP: Record 50064;
        PartidaComponentes: Record 50065;
        PartidaComponentesxOP: Record 50077;
    begin
        PartidasOP.RESET;
        PartidasOP.SETRANGE("Nº Partida", "Nº Partida");
        //-245
        //PartidasOP.DELETEALL;
        PartidasOP.DELETEALL(TRUE);
        PartidaComponentes.RESET;
        PartidaComponentes.SETRANGE("Nº Partida", "Nº Partida");
        PartidaComponentes.DELETEALL(TRUE);
        PartidaComponentesxOP.RESET;
        PartidaComponentesxOP.SETRANGE("Nº Partida", "Nº Partida");
        PartidaComponentesxOP.DELETEALL(TRUE);
        //+245
    end;

    trigger OnInsert()
    var
        ManufacturingSetup: Record 99000765;
        NoSeriesMgt: Codeunit 396;
    begin
        IF "Nº Partida" = '' THEN BEGIN
            ManufacturingSetup.GET;
            ManufacturingSetup.TESTFIELD("Nros. partidas");
            "Nº Partida" := NoSeriesMgt.GetNextNo(ManufacturingSetup."Nros. partidas", WORKDATE, TRUE);
            VALIDATE(Fecha, WORKDATE);
            VALIDATE(Usuario, USERID);
        END;
    end;
}

