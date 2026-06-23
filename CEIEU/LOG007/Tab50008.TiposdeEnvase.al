/// <summary>
/// Table Tipos de Envase (ID 50008).
/// </summary>
table 50008 "Tipos de Envase"
{
    Caption = 'Tipos de Envase';
    DataClassification = ToBeClassified;
    DataPerCompany = true;
    //+Q17187 LOG007
    LookupPageId = "Tipos de envase";
    DrillDownPageId = "Tipos de envase";
    //-Q17187 LOG007
    fields
    {
        field(1; Clase; Option)
        {
            Caption = 'Class';
            DataClassification = ToBeClassified;
            OptionMembers = Pallet,Package;
        }
        field(2; "Código"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
        }
        field(3; Nombre; Text[50])
        {
            Caption = 'Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Tara (Kg)"; Decimal)
        {
            Caption = 'Tare (Kg)';
            DataClassification = ToBeClassified;
        }
        field(5; "Superficie real (m2)"; Decimal)
        {
            Caption = 'Actual surface (m2)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                CalcularVolumen();
            end;
        }
        field(6; "Superficie Aparente (m2)"; Decimal)
        {
            Caption = 'Apparent surface (m2)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                CalcularVolumen();
            end;
        }
        field(7; "Altura (m)"; Decimal)
        {
            Caption = 'Height (m)';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                CalcularVolumen();
            end;
        }
        field(8; "Volumen real (m3)"; Decimal)
        {
            Caption = 'Actual volume (m3)';
            DataClassification = ToBeClassified;
        }
        field(9; "Volumen aparente (m3)"; Decimal)
        {
            Caption = 'Apparent volume (m3)';
            DataClassification = ToBeClassified;
        }
        field(10; Producto; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(20; "Descripción"; Text[100])
        {
            Caption = 'Description';

            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field(Producto)));
            Editable = false;

        }
        field(25; Gramos; Boolean)
        {
            Caption = 'Grams';
        }
    }
    keys
    {
        key(PK; Clase, "Código")
        {
            Clustered = true;
        }
    }
    procedure CalcularVolumen()
    begin
        "Volumen real (m3)" := "Superficie real (m2)" * "Altura (m)";
        "Volumen aparente (m3)" := "Superficie Aparente (m2)" * "Altura (m)";
    end;

    // procedure TranslateDescription(VAR Envases : Record "Tipos de envase";Language : Code[10])
    // begin
    //     IF EnvasesTranslation.GET(Envases.Clase,Envases.Código,Language) THEN
    //         Envases.Nombre :=  EnvasesTranslation.Traducción;
    // end;



}
