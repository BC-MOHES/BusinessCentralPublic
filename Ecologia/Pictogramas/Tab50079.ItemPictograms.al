/// <summary>
/// Table Item Pictograms (ID 50079).
/// </summary>
table 50079 "Item Pictograms"
{
    Caption = 'Item Pictograms';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; Item; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(11; Description; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(item.Description where("No." = field(Item)));
        }
        field(15; "Type"; Option)
        {
            Caption = 'Type';
            OptionCaption = '1,2,3,4,5,6';
            OptionMembers = "1","2","3","4","5","6";
        }
        field(20; "Pictogram Code"; Code[10])
        {
            Caption = 'Pictogram Code';
            DataClassification = ToBeClassified;
            TableRelation = "Pictogramas GHS/SGA";

            trigger OnValidate()
            var
                VarPicto: Record "Pictogramas GHS/SGA";
                InS: InStream;
                OutS: OutStream;
            begin
                // Buscar el registro origen donde está la imagen
                IF VarPicto.GET("Pictogram Code") THEN BEGIN
                    VarPicto.CALCFIELDS(Image);

                    IF VarPicto.Image.HASVALUE THEN BEGIN

                        // Crear un InStream desde la imagen origen
                        VarPicto.Image.CREATEINSTREAM(InS);

                        // Crear un OutStream hacia el campo CalculatedImage
                        "Pictogram Picture".CREATEOUTSTREAM(OutS);

                        // Copiar la imagen completa
                        COPYSTREAM(OutS, InS);

                    END ELSE
                        ERROR('La imagen en la tabla origen no existe.');
                END ELSE
                    ERROR('No se encontró el registro origen correspondiente.');
            end;
        }
        field(30; "Pictogram Description"; Text[50])
        {
            Caption = 'Pictogram Description';
            FieldClass = FlowField;
            CalcFormula = lookup("Pictogramas GHS/SGA".Description where(Cod = field("Pictogram Code")));
            TableRelation = "Pictogramas GHS/SGA".Description;
        }
        field(40; "Pictogram Picture"; Blob)
        {
            Caption = 'Pictogram Picture';
            Subtype = Bitmap;
            Compressed = false;
        }
    }
    keys
    {
        key(PK; Item, "Pictogram Code")
        {
            Clustered = true;
        }
    }

}
