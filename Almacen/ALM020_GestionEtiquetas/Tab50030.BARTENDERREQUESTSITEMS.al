/// <summary>
/// Table LIMS Labels (ID 50030).
/// </summary>
/// 
table 50030 "BARTENDER_REQUESTS_ITEMS"
{
    Caption = 'LIMS Labels';
    TableType = ExternalSQL;
    ExternalName = 'BARTENDER_REQUESTS_ITEMS';
    ExternalSchema = 'dbo';
    DataClassification = SystemMetadata;

    fields
    {
        field(10; ORIGREC; Integer)
        {
            Caption = 'ORIGREC';
            DataClassification = SystemMetadata;
        }
        field(20; ORIGSTS; Text[1])
        {
            Caption = 'ORIGSTS';
            DataClassification = SystemMetadata;
        }
        field(30; ID; Integer)
        {
            Caption = 'ID';
            DataClassification = SystemMetadata;
        }
        field(40; BATCHNO; Text[200])
        {
            Caption = 'BATCHNO';
            DataClassification = SystemMetadata;
        }
        field(45; MATCODE; Text[30])
        {
            Caption = 'MATCODE';
            DataClassification = SystemMetadata;
        }
        field(50; MATNAME; Text[250])
        {
            Caption = 'MATNAME';
            DataClassification = SystemMetadata;
        }
        field(60; INVENTORYID; Integer)
        {
            Caption = 'INVENTORYID';
            DataClassification = SystemMetadata;
        }
        field(70; BATCHID; Integer)
        {
            Caption = 'BATCHID';
            DataClassification = SystemMetadata;
        }
        field(80; RECORD_NUMBER; Integer)
        {
            Caption = 'RECORD_NUMBER';
            DataClassification = SystemMetadata;
        }
        field(90; RECORD_LABEL_IDENTIFICATION; Code[25])
        {
            Caption = 'RECORD_LABEL_IDENTIFICATION';
            DataClassification = SystemMetadata;
        }
        field(100; XDRUM_NUMBER; Integer)
        {
            Caption = 'XDRUM_NUMBER';
            DataClassification = SystemMetadata;
        }
        field(110; XDRUM_NUMBER_STRING; Text[100])
        {
            Caption = 'XDRUM_NUMBER_STRING';
            DataClassification = SystemMetadata;
        }
        field(120; TOTAL_LABELS_COUNT; Integer)
        {
            Caption = 'TOTAL_LABELS_COUNT';
            DataClassification = SystemMetadata;
        }
        field(130; SORTER; Integer)
        {
            Caption = 'SORTER';
            DataClassification = SystemMetadata;
        }
        field(140; STATUS; Text[15])
        {
            Caption = 'STATUS';
            DataClassification = SystemMetadata;
        }
        field(150; PAGE_N; Text[100])
        {
            Caption = 'PAGE_N';
            DataClassification = SystemMetadata;
        }
        field(160; AMOUNTLEFT; Decimal)
        {
            Caption = 'AMOUNTLEFT';
            DataClassification = SystemMetadata;
        }
        field(170; AMOUNT_UNIT_CODE; Text[10])
        {
            Caption = 'AMOUNT_UNIT_CODE';
            DataClassification = SystemMetadata;
        }
        field(180; OPENDATE; DateTime)
        {
            Caption = 'OPENDATE';
            DataClassification = SystemMetadata;
        }
        field(190; ENDDATE; DateTime)
        {
            Caption = 'ENDDATE';
            DataClassification = SystemMetadata;
        }
        field(200; GROSS_WEIGHT; Decimal)
        {
            Caption = 'GROSS_WEIGHT';
            DataClassification = SystemMetadata;
        }
        field(210; GROSS_WEIGHT_UNIT_CODE; Text[10])
        {
            Caption = 'GROSS_WEIGHT_UNIT_CODE';
            DataClassification = SystemMetadata;
        }
        field(220; DEPT; Text[20])
        {
            Caption = 'DEPT';
            DataClassification = SystemMetadata;
        }
        field(230; PRINTED; Text[50])
        {
            Caption = 'PRINTED';
            DataClassification = SystemMetadata;
        }
        field(240; LANGID; Text[4])
        {
            Caption = 'LANGID';
            DataClassification = SystemMetadata;
        }
        field(250; REPORTNAME; Text[100])
        {
            Caption = 'REPORTNAME';
            DataClassification = SystemMetadata;
        }
        field(260; TITLE; Text[100])
        {
            Caption = 'TITLE';
            DataClassification = SystemMetadata;
        }
        field(270; NDC_FIELD_30_CHAR; Text[30])
        {
            Caption = 'NDC_FIELD_30_CHAR';
            DataClassification = SystemMetadata;
        }
        field(280; PRODUCT_FIELD_255_CHAR; Text[255])
        {
            Caption = 'PRODUCT_FIELD_255_CHAR';
            DataClassification = SystemMetadata;
        }
        field(290; SPECCATEGORY; Text[50])
        {
            Caption = 'SPECCATEGORY';
            DataClassification = SystemMetadata;
        }
        field(300; ORDERS_INV_LAB_COMMENT; Text[2048])
        {
            Caption = 'ORDERS_INV_LAB_COMMENT';
            DataClassification = SystemMetadata;
        }
        field(310; COUNTRY_NAME; Text[50])
        {
            Caption = 'COUNTRY_NAME';
            DataClassification = SystemMetadata;
        }
        field(320; DEPT_ADDRESS_FIELD_200_CHAR; Text[200])
        {
            Caption = 'DEPT_ADDRESS_FIELD_200_CHAR';
            DataClassification = SystemMetadata;
        }
        field(330; DEPT_FAX_FIELD_25_CHAR; Text[25])
        {
            Caption = 'DEPT_FAX_FIELD_25_CHAR';
            DataClassification = SystemMetadata;
        }
        field(340; DEPT_PHONE_FIELD_25_CHAR; Text[25])
        {
            Caption = 'DEPT_PHONE_FIELD_25_CHAR';
            DataClassification = SystemMetadata;
        }
        field(350; DEPT_NAME_50_CHAR; Text[50])
        {
            Caption = 'DEPT_NAME_50_CHAR';
            DataClassification = SystemMetadata;
        }
        field(360; RETEST_OR_EXP_DATE_FIELD; Text[40])
        {
            Caption = 'RETEST_OR_EXP_DATE_FIELD';
            DataClassification = SystemMetadata;
        }
        field(370; BATCHES_CONTROL_NO; Text[15])
        {
            Caption = 'BATCHES_CONTROL_NO';
            DataClassification = SystemMetadata;
        }
        field(380; BATCH_STATUS; Text[15])
        {
            Caption = 'BATCH_STATUS';
            DataClassification = SystemMetadata;
        }
        field(390; BATCH_APPROVE_DATE; Text[40])
        {
            Caption = 'BATCH_APPROVE_DATE';
            DataClassification = SystemMetadata;
        }
        field(400; BSR_CONTAINERS; Text[80])
        {
            Caption = 'BSR_CONTAINERS';
            DataClassification = SystemMetadata;
        }
        field(410; BATCHES_SUPPBATCHNO; Text[255])
        {
            Caption = 'BATCHES_SUPPBATCHNO';
            DataClassification = SystemMetadata;
        }
        field(420; BSR_WEIGHT_FORMATTED; Text[50])
        {
            Caption = 'BSR_WEIGHT_FORMATTED';
            DataClassification = SystemMetadata;
        }
        field(430; CLIENT_ADDR_DESCR; Text[50])
        {
            Caption = 'CLIENT_ADDR_DESCR';
            DataClassification = SystemMetadata;
        }
        field(440; CLIENT_ADDR_FULL; Text[511])
        {
            Caption = 'CLIENT_ADDR_FULL';
            DataClassification = SystemMetadata;
        }
        field(450; CLIENT_ADDR_ZIP_CITY; Text[75])
        {
            Caption = 'CLIENT_ADDR_ZIP_CITY';
            DataClassification = SystemMetadata;
        }
        field(460; CLIENT_ADDR_REG_COUNTRY; Text[105])
        {
            Caption = 'CLIENT_ADDR_REG_COUNTRY';
            DataClassification = SystemMetadata;
        }
        field(470; CLIENT_LOT_REMARKS; Text[255])
        {
            Caption = 'CLIENT_LOT_REMARKS';
            DataClassification = SystemMetadata;
        }
        field(480; CLIENT_NAME; Text[50])
        {
            Caption = 'CLIENT_NAME';
            DataClassification = SystemMetadata;
        }
        field(490; CLIENT_NOTIFY_TO_NAME; Text[50])
        {
            Caption = 'CLIENT_NOTIFY_TO_NAME';
            DataClassification = SystemMetadata;
        }
        field(500; BCL_CONTAINERS; Text[8])
        {
            Caption = 'BCL_CONTAINERS';
            DataClassification = SystemMetadata;
        }
    }
    keys
    {
        key(PK; ORIGREC)
        {
            Clustered = true;
        }
    }

}
