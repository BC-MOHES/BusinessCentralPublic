table 50089 "Descarga de Cuba"
{
    Caption = 'Descarga de Cuba';
    DataClassification = ToBeClassified;

    fields
    {
        field(50000; "No Producto"; Code[20])
        {
            Caption = 'Item No.';
            Editable = false;
            TableRelation = Item;
        }
        field(50001; "No Documento"; Code[20])
        {
            Caption = 'Document No.';
            Editable = false;
        }
        field(50005; "Proveedor"; Code[20])
        {
            Caption = 'Vendor';
            Editable = true;
        }
        field(50010; "Transportista"; Code[20])
        {
            Caption = 'Carrier';
            Editable = true;
        }
        field(50015; "Imagen Matricula vehículo"; Blob)
        {
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
            Caption = 'Vehicle registration image';
        }
        field(50020; "Matrícula vehículo"; Code[20])
        {
            Caption = 'Vehicle registration';
            DataClassification = ToBeClassified;
        }
        field(50025; "Imagen Matrícula cisterna"; Blob)
        {
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
            Caption = 'Tank registration image';
        }
        field(50030; "Matrícula cisterna"; Code[20])
        {
            Caption = 'Tank registration';
            DataClassification = ToBeClassified;
        }
        field(50035; "Fecha y hora de descarga"; DateTime)
        {
            Caption = 'Unload date and time';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50036; "Fecha y hora comprobaciones"; DateTime)
        {
            Caption = 'Fecha y hora comprobaciones';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50037; "Fecha y hora mod. descarga"; DateTime)
        {
            Caption = 'Fecha y hora modalidad descarga';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50038; "Fecha y hora finalizacion"; DateTime)
        {
            Caption = 'Fecha y hora finalizacion descarga';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50045; "Nombre del chófer"; Code[40])
        {
            Caption = 'Driver`s name';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50050; "Fecha y hora de salida"; DateTime)
        {
            Caption = 'Date and time of departure';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50060; "Firma almacén"; Blob)
        {
            Caption = 'Warehouse Signature';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(50061; "Firma almacen mod descarga"; Blob)
        {
            Caption = 'Warehouse Signature mod descarga';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(50062; "Firma almacen finalizacion"; Blob)
        {
            Caption = 'Warehouse Signature ending';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(50065; "Firma chófer"; Blob)
        {
            Caption = 'Driver Signature';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(50066; "Firma chofer mod descarga"; Blob)
        {
            Caption = 'Driver Signature mod descarga';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(50067; "Firma chofer finalizacion"; Blob)
        {
            Caption = 'Driver Signature ending';
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }

        //CAMPOS PARA LAS CANTIDADES ASOCIADAS A CADA UNA DE LAS LÍNEAS DE PEDIDO DE COMPRA
        field(50070; "Total litros descargados"; Decimal)
        {
            Caption = 'Total liters discharged';
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(50075; "Litros proveedor"; Decimal)
        {
            Caption = 'Liters according to supplier delivery note';
            Editable = false;
            DataClassification = ToBeClassified;
        }

        field(50080; "DNI"; Code[30])
        {
            Caption = 'DNI';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50085; "Destinatario"; Text[2048])
        {
            Caption = 'Recipient';
            DataClassification = ToBeClassified;
            Editable = true;
        }

        field(50090; VarCertificadoLimpieza; Option)
        {
            Caption = 'Certificado de limpiezas de cisterna y conexiones';
            OptionMembers = "SI","NO","N/A";
        }
        field(50091; VarRetirada; Option)
        {
            Caption = 'Retirada de llaves del contacto del camión';
            OptionMembers = "SI","NO","N/A";
        }
        field(50095; VarEpis; Option)
        {
            Caption = 'EPIS. Calzado, gafas y guantes de seguridad y tener máscara a mano';
            OptionMembers = "SI","NO","N/A";
        }
        field(50100; VarMontaje; Option)
        {
            Caption = 'Correcta colocación de los calzos (si aplica)';
            OptionMembers = "SI","NO","N/A";
        }
        field(50105; VarConexion; Option)
        {
            Caption = 'Conexión cisterna toma tierra';
            OptionMembers = "SI","NO","N/A";
        }
        field(50110; VarBarandilla; Option)
        {
            Caption = 'Barandilla seguridad en posición';
            OptionMembers = "SI","NO","N/A";
        }
        field(50115; VarCapacidad; Option)
        {
            Caption = 'Comprobación capacidad de recepción';
            OptionMembers = "SI","NO","N/A";
        }
        field(50120; VarApertura; Option)
        {
            Caption = 'Apertura o cierre bocas de hombre';
            OptionMembers = "SI","NO","N/A";
        }
        field(50121; VarRepartidor; Option)
        {
            Caption = 'Comprobación de la colocación del repartidor (si se requiere)';
            OptionMembers = "SI","NO","N/A";
        }
        field(50125; VarMangueraCamion; Option)
        {
            Caption = 'Comprobación conexión manguera camión';
            OptionMembers = "SI","NO","N/A";
        }
        field(50130; VarMangueraCuba; Option)
        {
            Caption = 'Comprobación manguera cuba';
            OptionMembers = "SI","NO","N/A";
        }
        field(50135; VarInstalacion; Option)
        {
            Caption = 'Comprobación instalación hasta el depósito';
            OptionMembers = "SI","NO","N/A";
        }
        field(50140; VarAbrirAgua; Option)
        {
            Caption = 'Abrir agua o gases ácidos o amoniaco';
            OptionMembers = "SI","NO","N/A";
        }

        //COMPROBACIONES FINALIZACION DESCARGA
        field(50145; VarCerrarAgua; Option)
        {
            Caption = 'Cerrar agua, gases ácidos o amoniaco';
            OptionMembers = "SI","NO","N/A";
        }
        field(50150; VarDesconexion; Option)
        {
            Caption = 'Desconexión y limpieza manguera';
            OptionMembers = "SI","NO","N/A";
        }
        field(50155; VarCierre; Option)
        {
            Caption = 'Cierre capuchón y candado boca descarga';
            OptionMembers = "SI","NO","N/A";
        }
        field(50160; VarModalidadDescarga; Option)
        {
            Caption = 'Modalidad de decarga';
            OptionMembers = "Gravedad","Bomba","Presion";
        }

        //EN CASO DE QUE LA MODALIDAD SEA POR PRESION
        field(50165; VarDescargaPresion; Option)
        {
            Caption = 'Descarga a presión por';
            OptionMembers = "Nitrogeno","Aire","N/A";
        }
        field(50170; VarComprobarPresion; Option)
        {
            Caption = 'En caso de descarga a presión, comprobar descarga por debajo de: 1.5 Bar';
            OptionMembers = "SI","NO","N/A";
        }
        field(50175; VarSOP; Option)
        {
            Caption = 'Cumplimiento SOP-0301 durante la operación de muestreo';
            OptionMembers = "SI","NO","N/A";
        }
        field(50180; Lot; Code[20])
        {
            Caption = 'Lot';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key("Primary"; "No Producto", "No Documento")
        {

        }
    }
}