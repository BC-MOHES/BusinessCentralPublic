/// <summary>
/// Table Cab. Gestion Tareas MOEHS (ID 50050).
/// </summary>
table 50050 "Cab. Gestion Tareas MOEHS"
{
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(1; "Nº Tarea"; Code[10])
        {
            DataClassification = ToBeClassified;
            Caption = 'Task No.';
        }

        field(2; "Descripcion"; Text[120])
        {
            DataClassification = ToBeClassified;
            Caption = 'Title';
        }

        field(3; "Fecha"; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(4; "Solicitado/Usuario"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(5; "Departamento"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Administración","Comercial","Compras","Dirección","Ecologia","IT","Ingenieria","Logistica","Mantenimiento","Producción","QA","QC";
            Caption = 'Affected department';
        }

        field(6; "Mejora"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'Cód. Control de Cambios';

        }

        field(7; "Soluciona"; Text[250])
        {
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'NO SE UTILIZA';
        }

        field(8; "Estado"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "10%","20%","30%","40%","50%","60%","70%","80%","90%","Finalizado";
            ObsoleteState = Removed;
            ObsoleteReason = 'NO SE UTILIZA';
        }

        field(9; "Fecha Fin"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Control de Cambios"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Sin Abrir","Abierto","Aprobado","Rechazado";
            ObsoleteState = Removed;
            ObsoleteReason = 'NO SE UTILIZA';
        }
        field(11; "Tipo petición"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Nuevo Desarrollo","Correción","Mejora";
            Caption = 'Request type';
        }
        field(12; "Estado Petición"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = "Nuevo","Solicitado","Aprobado","En Desarrollo","En Validación","Finalizado","Rechazado","Viable","No viable";
        }
        field(13; "Actualizado por Usuario"; Code[50])
        {
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'NO SE UTILIZA';
        }
        field(14; "Fecha Ult.Actualización"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Date of last update';
        }
        field(15; "Fecha Límite"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Deadline';
        }
        field(16; "Descripción Extendida"; Text[500])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Comentarios"; Text[500])
        {
            DataClassification = ToBeClassified;
            Caption = 'Rejection reason';
        }
        field(18; "Estado Peticion New"; Enum DevelopmentStatus)
        {
            DataClassification = ToBeClassified;
            Caption = 'Request Status';
        }
        field(19; "Release"; Text[150])
        {
            DataClassification = ToBeClassified;
            Caption = 'Release';
        }
    }

    keys
    {
        key(PK; "Nº Tarea")
        {
            Clustered = true;
        }
    }

    var
        myInt: Integer;



    trigger OnModify()
    begin
        "Fecha Ult.Actualización" := Today;
    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}