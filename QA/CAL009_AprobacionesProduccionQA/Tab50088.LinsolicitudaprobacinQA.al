/// <summary>
/// 
/// </summary>
table 50088 "Lin. solicitud aprobación QA"
{
    Caption = 'Lin. solicitud aprobación QA';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; No; Code[20])
        {
            Caption = 'No';
            DataClassification = ToBeClassified;

        }
        field(20; "Nº línea"; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(30; OP; Code[20])
        {
            Caption = 'OP';
            DataClassification = ToBeClassified;
            TableRelation = IF ("Type Line" = CONST(OP)) "Production Order"."No." where(Status = filter(Released));

            trigger OnValidate()
            var
                Item: Record Item;
                OP_var: Record "Production Order";
            begin
                TESTFIELD("Type Line", "Type Line"::OP);
                // IF OP_var.GET(OP_var.Status::Released, Rec.OP) THEN BEGIN
                //     Description := OP_var.Description;

                // END;
            end;

        }
        field(31; "Production Structure"; Code[20])
        {
            Caption = 'Production Structure';
            DataClassification = ToBeClassified;
            TableRelation = "Production Structure Header M"."No.";
            trigger OnValidate()
            begin
                TESTFIELD("Type Line", "Type Line"::"Production Structure");

            end;
        }
        field(32; "Destroy Order No."; Code[20])
        {
            Caption = 'Destroy Order No.';
            DataClassification = ToBeClassified;
            TableRelation = "Maintenance Order"."Document No.";
            trigger OnValidate()
            begin
                TESTFIELD("Type Line", "Type Line"::"Production Structure");

            end;
        }
        field(40; OPLine; Integer)
        {
            Caption = 'OP line';
            DataClassification = ToBeClassified;
            TableRelation = "Prod. Order Line"."Line No." where("Prod. Order No." = field(OP));
            trigger OnValidate()
            var
                Item: Record Item;
                LineOP: Record "Prod. Order Line";
            begin
                if LineOP.get(LineOP.status::Released, rec.OP, rec.OPLine) then
                    Description := LineOP.Description;
            end;

        }
        field(50; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }

        field(70; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
        }

        field(90; Converted; Boolean)
        {
            Caption = 'Converted';
            DataClassification = ToBeClassified;
        }

        field(110; "Type Line"; Option)
        {
            Caption = 'Type Line';
            DataClassification = ToBeClassified;
            OptionMembers = " ",OP,"Production Structure","OP From Version","Destroy Order","Delete OP","Reprint LIMS","Change Pesada","Change Calendar";
        }
        field(111; Observaciones; Text[250])
        {
            Caption = 'Observations';
            DataClassification = ToBeClassified;
        }
        field(120; Confirmado; Boolean)
        {
            Caption = 'Confirmed';
            DataClassification = ToBeClassified;
        }
        field(121; "Version"; Integer)
        {
            Caption = 'Version';
            DataClassification = ToBeClassified;
        }
        field(122; "Motivo de eliminación"; Text[500])
        {
            Caption = 'Reason for deletion';
            DataClassification = ToBeClassified;

        }
        field(125; "Clasificación"; Option)
        {
            Caption = 'Classification';
            DataClassification = ToBeClassified;
            OptionMembers = " ","PA","PI","MP","SUM";
        }

        //CAMPOS PARA LA APROBACIÓN DE SOLICITUDES DE REIMPRESIÓN DE ETIQUETAS DE LIMS
        field(126; "ORIGREC"; Integer)
        {
            Caption = 'ORIGREC';
            DataClassification = ToBeClassified;

        }

        //CAMPOS PARA LA APROBACIÓN DE SOLICITUDES DE CAMBIO PESO EN REGISTRO PESADAS
        field(127; "NPesada"; Code[20])
        {
            Caption = 'Weight No.';
            DataClassification = ToBeClassified;

        }
        field(128; "Peso Neto"; Decimal)
        {
            Caption = 'Net weight';
            DataClassification = ToBeClassified;

        }
        field(129; "OP Lot"; Code[20])
        {
            Caption = 'OP Lot';
            DataClassification = ToBeClassified;
        }
        field(130; "Frecuencia Limpieza"; Integer)
        {
            Caption = 'Cleaning frequency';
            DataClassification = ToBeClassified;
        }
        field(131; "Fecha Ultima Limpieza"; Date)
        {
            Caption = 'Last date cleaning';
            DataClassification = ToBeClassified;
        }
        field(132; "Cod Miscelanea Limpieza"; Code[20])
        {
            Caption = 'Miscelanea Cleaning Code';
            DataClassification = ToBeClassified;
        }
        field(133; "Sala"; Code[20])
        {
            Caption = 'Sala';
            DataClassification = ToBeClassified;
        }
        field(134; "Elemento"; Text[2048])
        {
            Caption = 'Elemento';
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; No, "Nº línea")
        {
            Clustered = true;
        }
    }
    var
        SolicitudAprobacionQA: Record "Cab. solicitud aprobación QA";
        BoolStructure: Boolean;
        BoolOP: Boolean;



    trigger OnInsert();
    BEGIN
        SolicitudAprobacionQA.GET(No);
        SolicitudAprobacionQA.TESTFIELD(Status, SolicitudAprobacionQA.Status::Solicitado);
    END;

}
