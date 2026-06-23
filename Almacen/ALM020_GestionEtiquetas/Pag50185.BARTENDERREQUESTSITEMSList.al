/// <summary>
/// Page "BARTENDER_REQUESTS_ITEMS_List" (ID 50185).
/// </summary>
page 50185 BARTENDER_REQUESTS_ITEMS_List
{
    Caption = 'BARTENDER_REQUESTS_ITEMS_List';
    PageType = List;
    SourceTable = BARTENDER_REQUESTS_ITEMS;
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(ORIGREC; Rec.ORIGREC)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIGREC field.';
                }
                field(ORIGSTS; Rec.ORIGSTS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIGSTS field.';
                }
                field(ID; Rec.ID)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ID field.';
                }
                field(BATCHNO; Rec.BATCHNO)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCHNO field.';
                }
                field(MATCODE; Rec.MATCODE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the MATCODE field.';
                }
                field(MATNAME; Rec.MATNAME)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the MATNAME field.';
                }
                field(INVENTORYID; Rec.INVENTORYID)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INVENTORYID field.';
                }
                field(BATCHID; Rec.BATCHID)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCHID field.';
                }
                field(RECORD_NUMBER; Rec.RECORD_NUMBER)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RECORD_NUMBER field.';
                }
                field(XDRUM_NUMBER; Rec.XDRUM_NUMBER)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the XDRUM_NUMBER field.';
                }
                field(XDRUM_NUMBER_STRING; Rec.XDRUM_NUMBER_STRING)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the XDRUM_NUMBER_STRING field.';
                }
                field(TOTAL_LABELS_COUNT; Rec.TOTAL_LABELS_COUNT)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TOTAL_LABELS_COUNT field.';
                }
                field(SORTER; Rec.SORTER)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SORTER field.';
                }
                field(STATUS; Rec.STATUS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the STATUS field.';
                }
                field(PAGE_N; Rec.PAGE_N)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PAGE_N field.';
                }
                field(AMOUNTLEFT; Rec.AMOUNTLEFT)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AMOUNTLEFT field.';
                }
                field(ENDDATE; Rec.ENDDATE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ENDDATE field.';
                }
                field(GROSS_WEIGHT; Rec.GROSS_WEIGHT)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the GROSS_WEIGHT field.';
                }
                field(PRINTED; Rec.PRINTED)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PRINTED field.';
                }
                field(LANGID; Rec.LANGID)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the LANGID field.';
                }
                field(REPORTNAME; Rec.REPORTNAME)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REPORTNAME field.';
                }
                field(TITLE; Rec.TITLE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TITLE field.';
                }
                field(NDC_FIELD_30_CHAR; Rec.NDC_FIELD_30_CHAR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NDC_FIELD_30_CHAR field.';
                }
                field(PRODUCT_FIELD_255_CHAR; Rec.PRODUCT_FIELD_255_CHAR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PRODUCT_FIELD_255_CHAR field.';
                }
                field(SPECCATEGORY; Rec.SPECCATEGORY)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SPECCATEGORY field.';
                }
                field(ORDERS_INV_LAB_COMMENT; Rec.ORDERS_INV_LAB_COMMENT)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORDERS_INV_LAB_COMMENT field.';
                }
                field(COUNTRY_NAME; Rec.COUNTRY_NAME)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the COUNTRY_NAME field.';
                }
                field(DEPT_ADDRESS_FIELD_200_CHAR; Rec.DEPT_ADDRESS_FIELD_200_CHAR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DEPT_ADDRESS_FIELD_200_CHAR field.';
                }
                field(DEPT_FAX_FIELD_25_CHAR; Rec.DEPT_FAX_FIELD_25_CHAR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DEPT_FAX_FIELD_25_CHAR field.';
                }
                field(DEPT_PHONE_FIELD_25_CHAR; Rec.DEPT_PHONE_FIELD_25_CHAR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DEPT_PHONE_FIELD_25_CHAR field.';
                }
                field(DEPT_NAME_50_CHAR; Rec.DEPT_NAME_50_CHAR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DEPT_NAME_50_CHAR field.';
                }
                field(DEPT; Rec.DEPT)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DEPT field.';
                }
                field(BATCH_STATUS; Rec.BATCH_STATUS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCH_STATUS field.';
                }
                field(BATCHES_CONTROL_NO; Rec.BATCHES_CONTROL_NO)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCHES_CONTROL_NO field.';
                }
                field(BSR_CONTAINERS; Rec.BSR_CONTAINERS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BSR_CONTAINERS field.';
                }
                field(BATCHES_SUPPBATCHNO; Rec.BATCHES_SUPPBATCHNO)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCHES_SUPPBATCHNO field.';
                }
                field(BSR_WEIGHT_FORMATTED; Rec.BSR_WEIGHT_FORMATTED)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BSR_WEIGHT_FORMATTED field.';
                }
                field(CLIENT_ADDR_DESCR; Rec.CLIENT_ADDR_DESCR)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_ADDR_DESCR field.';
                }
                field(CLIENT_ADDR_FULL; Rec.CLIENT_ADDR_FULL)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_ADDR_FULL field.';
                }
                field(CLIENT_ADDR_ZIP_CITY; Rec.CLIENT_ADDR_ZIP_CITY)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_ADDR_ZIP_CITY field.';
                }
                field(CLIENT_ADDR_REG_COUNTRY; Rec.CLIENT_ADDR_REG_COUNTRY)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_ADDR_REG_COUNTRY field.';
                }
                field(CLIENT_LOT_REMARKS; Rec.CLIENT_LOT_REMARKS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_LOT_REMARKS field.';
                }
                field(CLIENT_NAME; Rec.CLIENT_NAME)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_NAME field.';
                }
                field(CLIENT_NOTIFY_TO_NAME; Rec.CLIENT_NOTIFY_TO_NAME)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLIENT_NOTIFY_TO_NAME field.';
                }
                field(AMOUNT_UNIT_CODE; Rec.AMOUNT_UNIT_CODE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AMOUNT_UNIT_CODE field.';
                }
                field(BATCH_APPROVE_DATE; Rec.BATCH_APPROVE_DATE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCH_APPROVE_DATE field.';
                }
                field(BCL_CONTAINERS; Rec.BCL_CONTAINERS)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BCL_CONTAINERS field.';
                }
                field(GROSS_WEIGHT_UNIT_CODE; Rec.GROSS_WEIGHT_UNIT_CODE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the GROSS_WEIGHT_UNIT_CODE field.';
                }
                field(OPENDATE; Rec.OPENDATE)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the OPENDATE field.';
                }
                field(RECORD_LABEL_IDENTIFICATION; Rec.RECORD_LABEL_IDENTIFICATION)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RECORD_LABEL_IDENTIFICATION field.';
                }
                field(RETEST_OR_EXP_DATE_FIELD; Rec.RETEST_OR_EXP_DATE_FIELD)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RETEST_OR_EXP_DATE_FIELD field.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Cambio estado PENGING")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    EtiquetasLIMS: Record "BARTENDER_REQUESTS_ITEMS";
                begin
                    CurrPage.SetSelectionFilter(EtiquetasLIMS);

                    IF EtiquetasLIMS.FINDSET THEN BEGIN
                        repeat
                            EtiquetasLIMS.PRINTED := 'PENDING';
                            EtiquetasLIMS.Modify();
                        until EtiquetasLIMS.Next() = 0;
                    end;
                end;
            }

            action("Cambio estado NO")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    EtiquetasLIMS: Record "BARTENDER_REQUESTS_ITEMS";
                begin
                    CurrPage.SetSelectionFilter(EtiquetasLIMS);

                    IF EtiquetasLIMS.FINDSET THEN BEGIN
                        repeat
                            EtiquetasLIMS.PRINTED := 'NO';
                            EtiquetasLIMS.Modify();
                        until EtiquetasLIMS.Next() = 0;
                    end;
                end;
            }
        }
    }
}
