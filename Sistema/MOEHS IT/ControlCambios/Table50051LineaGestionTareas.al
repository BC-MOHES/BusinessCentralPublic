/// <summary>
/// Table Lin. Gestion Tareas MOEHS (ID 50051).
/// </summary>
table 50051 "Lin. Gestion Tareas MOEHS"
{
    DataClassification = ToBeClassified;
    DataPerCompany = false;
    Caption = 'Objetos Afectados';

    fields
    {
        field(1; "Nº Tarea"; Code[10])
        {
            DataClassification = ToBeClassified;
        }

        field(2; "Nº Linea"; Integer)
        {
            DataClassification = ToBeClassified;
        }

        field(3; "Object Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Table Data","Table","Report","CodeUnit","XMLport","MenuSuite","Page","Query","System";
        }

        field(4; "Object ID"; Integer)
        {
            DataClassification = ToBeClassified;
            TableRelation = IF ("Object Type" = CONST("Table Data")) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Table))
            ELSE
            IF ("Object Type" = CONST(Table)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Table))
            ELSE
            IF ("Object Type" = CONST(Report)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Report))
            ELSE
            IF ("Object Type" = CONST(Codeunit)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Codeunit))
            ELSE
            IF ("Object Type" = CONST(XMLport)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(XMLport))
            ELSE
            IF ("Object Type" = CONST(MenuSuite)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(MenuSuite))
            ELSE
            IF ("Object Type" = CONST(Page)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Page))
            ELSE
            IF ("Object Type" = CONST(Query)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Query))
            ELSE
            IF ("Object Type" = CONST(System)) AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(System));
        }

        field(5; "Object Name"; Text[249])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = field("Object Type"),
                                                                            "Object ID" = field("Object ID")));

        }

        field(6; "Id."; Code[10])
        {

        }
        field(7; "Descripción"; Text[120])
        {

        }

        field(8; "Development"; Boolean)
        {

        }

        field(9; "Test"; Boolean)
        {

        }

        field(10; "Production"; Boolean)
        {

        }
    }

    keys
    {
        key(PK; "Nº Tarea", "Nº Linea")
        {
            Clustered = true;
        }
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}