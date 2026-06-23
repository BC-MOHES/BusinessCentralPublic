
/// <summary>
/// Table "BC_Request_Items" (ID 50003).
/// Tabla para gestionar las impresiones/re-impresiones de etiquetas generadas en LIMS.
/// </summary>
table 50003 BC_Request_Items
{
    Caption = 'BC_Request_Items';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; ORIGREC; Integer)
        {
            Caption = 'ORIGREC';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(2; ORIGSTS; Text[1])
        {
            Caption = 'ORIGSTS';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(3; ID; Integer)
        {
            Caption = 'ID';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(4; BATCHNO; Text[25])
        {
            Caption = 'BACHNO';
            DataClassification = ToBeClassified;
        }
        field(5; MATCODE; Text[30])
        {
            Caption = 'MATCODE';
            DataClassification = ToBeClassified;
            //NotBlank = true; 

        }
        field(6; MATNAME; Text[250])
        {
            Caption = 'MATNAME';
            DataClassification = ToBeClassified;
        }
        field(7; INVENTORYID; Integer)
        {
            Caption = 'INVETORYID';
            DataClassification = ToBeClassified;
        }
        field(8; BATCHID; Integer)
        {
            Caption = 'BATCHID';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(9; RECORD_NUMBER; Integer)
        {
            Caption = 'RECORD_NUMBER';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(10; RECORD_LABEL_IDENTIFICATION; Text[25])
        {
            Caption = 'RECORD_LABEL_IDENTIFICATION';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(11; XDRUM_NUMBER; Integer)
        {
            Caption = 'XDRUM_NUMBER';
            DataClassification = ToBeClassified;
        }
        field(12; XDRUM_NUMBER_STRING; Text[100])
        {
            Caption = 'XDRUM_NUMBER_STRING';
            DataClassification = ToBeClassified;
        }
        field(13; TOTAL_LABELS_COUNT; Integer)
        {
            Caption = 'TOTAL_LABELS_COUNT';
            DataClassification = ToBeClassified;
        }
        field(14; SORTER; Integer)
        {
            Caption = 'SORTER';
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(15; STATUS; Text[15])
        {
            Caption = 'STATUS';
            DataClassification = ToBeClassified;
            NotBlank = true;
        }
        field(16; PAGE_N; Text[3])
        {
            Caption = 'PAGE_N';
            DataClassification = ToBeClassified;
        }
        field(17; AMOUNTLEFT; Integer)
        {
            Caption = 'AMOUNTLEFT';
            DataClassification = ToBeClassified;
        }
        field(18; AMOUNT_UNIT_CODE; Text[10])
        {
            Caption = 'AMOUNT_UNIT_CODE';
            DataClassification = ToBeClassified;
        }
        field(19; OPENDATE; DateTime)
        {
            Caption = 'OPENDATE';
            DataClassification = ToBeClassified;
        }
        field(20; PRINTED; Text[50])
        {
            Caption = 'PRINTED';
            DataClassification = ToBeClassified;
        }
        field(21; ENDDATE; DateTime)
        {
            Caption = 'ENDDATE';
            DataClassification = ToBeClassified;
        }
        field(22; GROSS_WEIGHT; Integer)
        {
            Caption = 'GROSS_WEIGHT';
            DataClassification = ToBeClassified;
        }
        field(23; GROSS_WEIGHT_UNIT_CODE; Text[10])
        {
            Caption = 'GROSS_WEIGHT_UNIT_CODE';
            DataClassification = ToBeClassified;
        }
        field(24; DEPT; Text[20])
        {
            Caption = 'DEPT';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(25; LANGID; Text[4])
        {
            Caption = 'LANGID';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio
        }
        field(26; REPORTNAME; Text[100])
        {
            Caption = 'REPORTNAME';
            DataClassification = ToBeClassified;
            //NotBlank = false; // Obligatorio

        }
        field(27; TITLE; Text[100])
        {
            Caption = 'TITLE';
            DataClassification = ToBeClassified;
        }
        field(28; NDC_FIELD_30_CHAR; Text[30])
        {
            Caption = 'NDC_FIELD_30_CHAR';
            DataClassification = ToBeClassified;
        }
        field(29; PRODUCT_FIELD_255_CHAR; Text[255])
        {
            Caption = 'PRODUCT_FIELD_255_CHAR';
            DataClassification = ToBeClassified;
        }
        field(30; SPECCATEGORY; Text[50])
        {
            Caption = 'SPECCATEGORY';
            DataClassification = ToBeClassified;
        }
        field(31; ORDERS_INV_LAB_COMMENT; Text[2048])
        {
            Caption = 'ORDERS_INV_LAB_COMMENT';
            DataClassification = ToBeClassified;
        }
        field(32; COUNTRY_NAME; Text[50])
        {
            Caption = 'COUNTRY_NAME';
            DataClassification = ToBeClassified;
        }
        field(33; DEPT_ADDRESS_FIELD_200_CHAR; Text[200])
        {
            Caption = 'DEPT_ADDRESS_FIELD_200_CHAR';
            DataClassification = ToBeClassified;
        }
        field(34; DEPT_FAX_FIELD_25_CHAR; Text[25])
        {
            Caption = 'DEPT_FAX_FIELD_25_CHAR';
            DataClassification = ToBeClassified;
        }
        field(35; DEPT_PHONE_FIELD_25_CHAR; Text[25])
        {
            Caption = 'DEPT_PHONE_FIELD_25_CHAR';
            DataClassification = ToBeClassified;
        }
        field(36; DEPT_NAME_50_CHAR; Text[50])
        {
            Caption = 'DEPT_NAME_50_CHAR';
            DataClassification = ToBeClassified;
        }
        field(37; RETEST_OR_EXP_DATE_FIELD; Text[40])
        {
            Caption = 'RETEST_OR_EXP_DATE_FIELD';
            DataClassification = ToBeClassified;
        }
        field(38; BATCHES_CONTROL_NO; Text[15])
        {
            Caption = 'BATCHES_CONTROL_NO';
            DataClassification = ToBeClassified;
        }
        field(39; BATCH_STATUS; Text[15])
        {
            Caption = 'BATCH_STATUS';
            DataClassification = ToBeClassified;
        }
        field(40; BATCH_APPROVE_DATE; Text[40])
        {
            Caption = 'BATCH_APPROVE_DATE';
            DataClassification = ToBeClassified;
        }
        field(41; BSR_CONTAINERS; Text[10])
        {
            Caption = 'BSR_CONTAINERS';
            DataClassification = ToBeClassified;
        }
        field(42; BATCHES_SUPPBATCHNO; Text[255])
        {
            Caption = 'BATCHES_SUPPBATCHNO';
            DataClassification = ToBeClassified;
        }
        field(43; BSR_WEIGHT_FORMATTED; Text[50])
        {
            Caption = 'BSR_WEIGHT_FORMATTED';
            DataClassification = ToBeClassified;
        }
        field(44; CLIENT_ADDR_DESCR; Text[50])
        {
            Caption = 'CLIENT_ADDR_DESCR';
            DataClassification = ToBeClassified;
        }
        field(45; CLIENT_ADDR_FULL; Text[511])
        {
            Caption = 'CLIENT_ADDR_FULL';
            DataClassification = ToBeClassified;
        }
        field(46; CLIENT_ADDR_ZIP_CITY; Text[75])
        {
            Caption = 'CLIENT_ADDR_ZIP_CITY';
            DataClassification = ToBeClassified;
        }
        field(47; CLIENT_ADDR_REG_COUNTRY; Text[105])
        {
            Caption = 'CLIENT_ADDR_REG_COUNTRY';
            DataClassification = ToBeClassified;
        }
        field(48; CLIENT_LOT_REMARKS; Text[255])
        {
            Caption = 'CLIENT_LOT_REMARKS';
            DataClassification = ToBeClassified;
        }
        field(49; CLIENT_NAME; Text[50])
        {
            Caption = 'CLIENT_NAME';
            DataClassification = ToBeClassified;
        }
        field(50; CLIENT_NOTIFY_TO_NAME; Text[50])
        {
            Caption = 'CLIENT_NOTIFY_TO_NAME';
            DataClassification = ToBeClassified;
        }
        field(51; BCL_CONTAINERS; Text[8])
        {
            Caption = 'BCL_CONTAINERS';
            DataClassification = ToBeClassified;
        }
        field(52; CREATEDATE; DateTime)
        {
            Caption = 'CREATEDATE';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; ID, RECORD_NUMBER)
        {
            Clustered = true;
        }
    }
}
