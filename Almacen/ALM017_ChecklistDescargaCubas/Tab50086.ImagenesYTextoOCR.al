table 50086 "Imagenes y Texto OCR"
{
    Caption = 'Imagenes y Texto OCR';
    DataClassification = ToBeClassified;
    fields
    {
        field(1; Code; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "No. producto"; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Imagen Matrícula vehículo"; Blob)
        {
            Caption = 'Vehicle registration image';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(4; "Matrícula vehículo"; Code[20])
        {
            Caption = 'Vehicle registration';
            DataClassification = ToBeClassified;
        }
        field(5; "Imagen Matrícula cisterna"; Blob)
        {
            Caption = 'Tank registration image';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }

        field(6; "Matrícula cisterna"; Code[20])
        {
            Caption = 'Tank registration';
            DataClassification = ToBeClassified;
        }
        field(7; "Firma almacén"; Blob)
        {
            Caption = 'Warehouse Signature';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(8; "Firma chófer"; Blob)
        {
            Caption = 'Driver Signature';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(9; "Tipo formulario"; Code[20])
        {
            Caption = 'Form type';
            DataClassification = ToBeClassified;
        }
        field(10; "No. documento"; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(11; "Firma almacen mod"; Blob)
        {
            Caption = 'Warehouse Signature mod';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(12; "Firma chofer mod"; Blob)
        {
            Caption = 'Driver Signature mod';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(13; "Firma almacen finalizacion"; Blob)
        {
            Caption = 'Warehouse Signature ending';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(14; "Firma chofer finalizacion"; Blob)
        {
            Caption = 'Driver Signature ending';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }


    }

    keys
    {
        key("Primary"; "No. producto", "No. documento")
        {

        }
    }
}