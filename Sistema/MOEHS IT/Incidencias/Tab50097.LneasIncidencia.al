table 50097 "Líneas Incidencia"
{
    Caption = 'Líneas Incidencias';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
        }
        field(15; "No. línea"; Integer)
        {
            Caption = 'No. línea';
            //OptionMembers = Logística,Comercial,Compras,Almacén,Producción,QA,QC,Medioambiente,Administración;
        }
        field(30; "Usuario"; Code[20])
        {
            Caption = 'Usuario';
            DataClassification = ToBeClassified;
        }
        field(40; "Fecha"; Date)
        {
            Caption = 'Fecha entrada';
            DataClassification = ToBeClassified;
        }
        field(50; Comentario; Text[2048])
        {
            Caption = 'Comentario';
            DataClassification = ToBeClassified;
        }
        field(60; Image; MediaSet)
        {
            Caption = 'Imagen';
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key(Key1; "No.", "No. línea")
        {
        }

    }

    var
        Incidencias: Record Incidencias;
        LinIncidencias: Record "Líneas Incidencia";

    trigger OnInsert();
    BEGIN
        Usuario := UserId;
        Fecha := WorkDate();
        //COMPROBAR SI HAY ALGUNA OTRA LÍNEA MÁS ASOCIADA A ESA INCIDENCIA. SI ES LA PRIMERA, ENVIAR MAIL A PRO (ÁFRICA, VANESSA, XAVI Y PABLO)

    END;




}