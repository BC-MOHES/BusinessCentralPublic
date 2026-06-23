table 50025 "Color Code"
{
    Caption = 'Color Code';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Code; Code[20])
        {
            Caption = 'Color Code';
        }
        field(2; "Bold"; Boolean)
        {
            Caption = 'Bold';
            DataClassification = ToBeClassified;
        }
        field(3; "Color Name"; Option)
        {
            OptionMembers = black,blue,red,green,yellow;
            OptionCaptionML = ENU = 'black,blue,red,green,yellow', ESP = 'negro,azul,rojo,verde,amarillo', FRA = 'noir,bleu,rouge,vert,jaune';
            CaptionML = ENU = 'Color Name', ESP = 'Nombre Color', FRA = 'Couleur nom';
            DataClassification = ToBeClassified;
        }

        field(4; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(5; "RGB Value"; Integer)
        {
            CaptionML = ENU = 'RGB Value', ESP = 'Valor RGB', FRA = 'Valeur RGB';
            DataClassification = ToBeClassified;
        }
    }
}