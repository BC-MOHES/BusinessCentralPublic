table 50026 "Imagenes pedidos"
{
    Caption = 'Requested images';
    DataClassification = ToBeClassified;
    DataPerCompany = false;
    fields
    {
        field(1; Code; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "No. pedido"; Code[20])
        {
            Caption = 'No. pedido';
            DataClassification = ToBeClassified;
        }
        field(3; "Imagen"; Blob)
        {
            Caption = 'Imagen pedido';
            DataClassification = ToBeClassified;
            Subtype = Bitmap;
        }
        field(4; "Tipo pedido"; Option)
        {
            OptionMembers = "Venta","Compra","Recepciones de Compra";
            Caption = 'Tipo de pedido';
            DataClassification = ToBeClassified;
        }
        field(5; "Secuencia"; Integer)
        {
            DataClassification = ToBeClassified;
        }


    }


}