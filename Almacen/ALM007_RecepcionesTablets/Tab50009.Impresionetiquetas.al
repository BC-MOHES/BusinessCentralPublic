table 50009 "Impresion etiquetas"
{
    // 031 15.02.19 VCC Impresión etiquetas Bartender.
    // 150 19.12.19 VCC Campos nuevos para impresión etquetas logistica.
    // ??? 25.02.20 XGG Campos nuevos para impresión etiquetas rechaces.
    // 159 06.03.20 VCC: Solicitudes de reimpresion de etiquetas.


    fields
    {
        field(1; "No. impresion"; Integer)
        {
        }
        field(2; "No. producto"; Code[20])
        {
        }
        field(3; Fecha; Date)
        {
        }
        field(4; Lote; Code[20])
        {
        }
        field(5; Status; Code[20])
        {
        }
        field(6; "No. etiqueta"; Text[30])
        {
        }
        field(7; Impresa; Boolean)
        {
        }
        field(8; Formato; Code[20])
        {

        }
        field(9; Descripcion; Text[100])
        {
        }
        field(10; "Total etiquetas"; Integer)
        {
        }
        field(11; "User ID"; Code[50])
        {
            Caption = 'User ID';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;

            trigger OnLookup()
            var
                UserMgt: Codeunit 418;
            begin
            end;
        }
        field(12; TextEtiqueta; Text[30])
        {
            Caption = 'TextEtiqueta';
        }
        field(13; TextMuestra; Text[30])
        {
            Caption = 'TextMuestra';
        }
        field(14; Variante; Code[20])
        {
            Caption = 'Variante';
        }
        field(15; OP; Code[20])
        {
            Caption = 'OP';
        }
        field(16; "Posición OP"; Code[10])
        {
            Caption = 'Posición OP';
        }
        field(17; "Nº pedido venta"; Code[20])
        {
            Caption = 'Nº pedido venta';
            Description = '150';
        }
        field(18; Destino; Text[50])
        {
            Caption = 'Destino';
            Description = '150';
        }
        field(19; Empresa; Text[100])
        {
            Caption = 'Empresa';
            Description = '150';
        }
        field(20; "Dirección empresa"; Text[350])
        {
            Caption = 'Direccion empresa';
            Description = '150';
        }
        field(21; "Dirección envío"; Text[350])
        {
            Caption = 'Dirección envío';
            Description = '150';
        }
        field(22; "Telefono empresa"; Text[50])
        {
            Caption = 'Telefono empresa';
            Description = '150';
        }
        field(23; "Texto producto ADR ENU"; Text[125])
        {
            Caption = 'Texto producto ADR ENU';
            Description = '150';
        }
        field(24; "Texto producto ADR ESP"; Text[125])
        {
            Caption = 'Texto producto ADR ESP';
            Description = '150';
        }
        field(25; Peso; Decimal)
        {
            Caption = 'Peso';
            Description = '150';
        }
        field(26; "Retest Date"; Date)
        {
            Caption = 'Fecha Retest';
        }
        field(27; "Mov Date"; Date)
        {
            Caption = 'Fecha Mov';
        }
        field(28; "Nº solicitud reimpresión"; Code[20])
        {
            Description = '159';
        }
        field(29; "Telefono destino"; Text[50])
        {
            Description = '150';
        }
        field(30; "Peso Total"; Decimal)
        {
            Description = '150';
        }
        field(31; USA; Boolean)
        {
        }
        field(32; "Texto USA"; Text[250])
        {
        }
        field(33; "Código barras"; Text[250])
        {
        }
        field(40; Image; BLOB)
        {
            Caption = 'Image';
            Compressed = false;
            Description = '249';
            SubType = Bitmap;
        }
        field(45; Letra; Text[1])
        {

        }
        field(50; Homologacion; Boolean)
        {
            Caption = 'Homologacion';
        }
        field(55; "QR Code"; Text[2048])
        {
            Caption = 'QR Code';
        }
        field(60; Printer; Code[200])
        {
            Caption = 'Printer';
        }
    }

    keys
    {
        key(Key1; "No. impresion")
        {
        }
    }

    fieldgroups
    {
    }
}

