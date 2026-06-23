/// <summary>
/// Page External LIMS Labels (ID 50036).
/// </summary>
page 50037 "LIMS Labels Print pending"
{
    Caption = 'LIMS Labels Print pending';
    PageType = List;
    SourceTable = "BARTENDER_REQUESTS_ITEMS";
    // SourceTableView = where(PRINTED = filter('NO'));
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                // field(ORIGREC; Rec.ORIGREC)
                // {
                //     ApplicationArea = All;
                // }
                // field(ORIGSTS; Rec.ORIGSTS)
                // {
                //     ApplicationArea = All;
                // }
                // field(ID; Rec.ID)
                // {
                //     ApplicationArea = All;
                // }
                field(BATCHNO; Rec.BATCHNO)
                {
                    ApplicationArea = All;
                }
                field(MATCODE; Rec.MATCODE)
                {
                    ApplicationArea = All;
                }
                field(MATNAME; Rec.MATNAME)
                {
                    ApplicationArea = All;
                }
                // field(INVENTORYID; Rec.INVENTORYID)
                // {
                //     ApplicationArea = All;
                // }
                // field(BATCHID; Rec.BATCHID)
                // {
                //     ApplicationArea = All;
                // }
                // field(RECORD_NUMBER; Rec.RECORD_NUMBER)
                // {
                //     ApplicationArea = All;
                // }
                // field(RECORD_LABEL_IDENTIFICATION; Rec.RECORD_LABEL_IDENTIFICATION)
                // {
                //     ApplicationArea = All;
                // }
                // field(XDRUM_NUMBER; Rec.XDRUM_NUMBER)
                // {
                //     ApplicationArea = All;
                // }
                // field(XDRUM_NUMBER_STRING; Rec.XDRUM_NUMBER_STRING)
                // {
                //     ApplicationArea = All;
                // }
                field(PAGE_N; Rec.PAGE_N)
                {
                    ApplicationArea = All;
                }
                field(TOTAL_LABELS_COUNT; Rec.TOTAL_LABELS_COUNT)
                {
                    ApplicationArea = All;
                }
                // field(SORTER; Rec.SORTER)
                // {
                //     ApplicationArea = All;
                // }
                // field(STATUS; Rec.STATUS)
                // {
                //     ApplicationArea = All;
                // }

                // field(AMOUNTLEFT; Rec.AMOUNTLEFT)
                // {
                //     ApplicationArea = All;
                // }
                // field(AMOUNT_UNIT_CODE; Rec.AMOUNT_UNIT_CODE)
                // {
                //     ApplicationArea = All;
                // }
                // field(OPENDATE; Rec.OPENDATE)
                // {
                //     ApplicationArea = All;
                // }
                // field(ENDDATE; Rec.ENDDATE)
                // {
                //     ApplicationArea = All;
                // }
                // field(GROSS_WEIGHT; Rec.GROSS_WEIGHT)
                // {
                //     ApplicationArea = All;
                // }
                // field(GROSS_WEIGHT_UNIT_CODE; Rec.GROSS_WEIGHT_UNIT_CODE)
                // {
                //     ApplicationArea = All;
                // }
                // field(DEPT; Rec.DEPT)
                // {
                //     ApplicationArea = All;
                // }
                // field(PRINTED; Rec.PRINTED)
                // {
                //     ApplicationArea = All;
                // }
                // field(LANGID; Rec.LANGID)
                // {
                //     ApplicationArea = All;
                // }
                // field(REPORTNAME; Rec.REPORTNAME)
                // {
                //     ApplicationArea = All;
                // }
                // field(TITTLE; Rec.TITLE)
                // {
                //     ApplicationArea = All;
                // }
                // field(NDC_FIELD_30_CHAR; Rec.NDC_FIELD_30_CHAR)
                // {
                //     ApplicationArea = All;
                // }
                // field(SPECCATEGORY; Rec.SPECCATEGORY)
                // {
                //     ApplicationArea = All;
                // }
                field(ORDERS_INV_LAB_COMMENT; Rec.ORDERS_INV_LAB_COMMENT)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                }
                // field(COUNTRY_NAME; Rec.COUNTRY_NAME)
                // {
                //     ApplicationArea = All;
                // }
                // field(DEPT_ADDRESS_FIELD_200_CHAR; Rec.DEPT_ADDRESS_FIELD_200_CHAR)
                // {
                //     ApplicationArea = All;
                // }
                // field(DEPT_FAX_FIELD_25_CHAR; Rec.DEPT_FAX_FIELD_25_CHAR)
                // {
                //     ApplicationArea = All;
                // }
                // field(DEPT_NAME_50_CHAR; Rec.DEPT_NAME_50_CHAR)
                // {
                //     ApplicationArea = All;
                // }
                // field(DEPT_PHONE_FIELD_25_CHAR; Rec.DEPT_PHONE_FIELD_25_CHAR)
                // {
                //     ApplicationArea = All;
                // }
                // field(RETEST_OR_EXP_DATE_FIELD; Rec.RETEST_OR_EXP_DATE_FIELD)
                // {
                //     ApplicationArea = All;
                // }
                // field(BATCHE_CONTROL_NO; Rec.BATCHES_CONTROL_NO)
                // {
                //     ApplicationArea = All;
                // }
                // field(BATCH_STATUS; Rec.BATCH_STATUS)
                // {
                //     ApplicationArea = All;
                // }
                // field(BATCH_APPROVE_DATE; Rec.BATCH_APPROVE_DATE)
                // {
                //     ApplicationArea = All;
                // }
                field(BSR_CONTAINERS; Rec.BSR_CONTAINERS)
                {
                    ApplicationArea = All;
                    Caption = 'Quality';
                }
                // field(BATCHES_SUPPBATCHNO; Rec.BATCHES_SUPPBATCHNO)
                // {
                //     ApplicationArea = All;
                // }
                // field(BSR_WEIGHT_FORMATTED; Rec.BSR_WEIGHT_FORMATTED)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_ADDR_DESCR; Rec.CLIENT_ADDR_DESCR)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_ADDR_FULL; Rec.CLIENT_ADDR_FULL)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_ADDR_ZIP_CITY; Rec.CLIENT_ADDR_ZIP_CITY)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_ADDR_REG_COUNTRY; Rec.CLIENT_ADDR_REG_COUNTRY)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_LOT_REMARKS; Rec.CLIENT_LOT_REMARKS)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_NAME; Rec.CLIENT_NAME)
                // {
                //     ApplicationArea = All;
                // }
                // field(CLIENT_NOTIFY_TO_NAME; Rec.CLIENT_NOTIFY_TO_NAME)
                // {
                //     ApplicationArea = All;
                // }
                // field(PRODUCT_FIELD_255_CHAR; Rec.PRODUCT_FIELD_255_CHAR)
                // {
                //     ApplicationArea = All;
                // }
                // field(BCL_CONTAINERS; Rec.BCL_CONTAINERS)
                // {
                //     ApplicationArea = All;
                // }
            }
        }
    }
    Actions
    {
        area(Processing)
        {
            action("Realease Print")
            {
                ApplicationArea = All;
                Caption = 'Print selected records';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = PrintCheck;

                trigger OnAction()
                var
                    LimsLabels: Record 50030;
                    Packing: Record "Cab. Pre-Packing List";
                    NEnvases: Integer;
                    Text001: Label 'Are you sure you want to print the selected labels?';
                    Text002: Label 'You cannot select more labels than the number of containers in the order';
                begin
                    if Confirm(Text001, false) then begin
                        CurrPage.SetSelectionFilter(LimsLabels);
                        //CONTROL PARA CHECKEAR SI CANTIDAD ETIQUETAS SELECCIONADAS ES MENOR O IGUAL A ENVASES DE PACKING
                        Packing.Reset();
                        Packing.SetRange("Nº Pedido", VarPedido);
                        if Packing.FindFirst() then begin
                            Packing.CalcFields("Total Cdad. Packages");
                            NEnvases := Packing."Total Cdad. Packages";
                        end;
                        if NEnvases < LimsLabels.Count then
                            Error(Text002);
                        if LimsLabels.FindSet() then begin
                            repeat
                                LimsLabels.PRINTED := 'PENDING';
                                LimsLabels.Modify();
                            until LimsLabels.Next() = 0;
                        end;
                    end;
                end;
            }
        }
    }

    var
        VarMatCode: Text[30];
        VarBatchNo: Text[25];
        VarDept: Text[20];
        VarPrinted: Text[50];
        VarTitle: Text[100];
        VarPedido: Code[20];

    procedure setInfo(RecMatCode: Text[30]; RecBatchNo: Text[25]; RecDept: Text[20]; RecPrinted: Text[50]; RecTitle: Text[100])
    begin
        VarMatCode := RecMatCode;
        VarBatchNo := RecBatchNo;
        VarDept := RecDept;
        VarPrinted := RecPrinted;
        VarTitle := RecTitle;
    end;

    procedure setPedido(RecPedido: Code[20])
    begin
        VarPedido := RecPedido;
    end;

    // trigger oninit()
    // var
    //     DatabaseName: Text;

    // begin
    //     DatabaseName := 'BCMOEHS180';

    //     if HasTableConnection(TableConnectionType::ExternalSQL, DatabaseName) then
    //         UnregisterTableConnection(TableConnectionType::ExternalSQL, DatabaseName);
    //     //Conexión SQL
    //     RegisterTableConnection(TableConnectionType::ExternalSQL, DatabaseName, 'Data Source=SRVBCSQL;Initial Catalog=BCMOEHS180;User ID=BCConn;Password=Pandora0520;');
    //     //Conexión Windows
    //     // RegisterTableConnection(TableConnectionType::ExternalSQL, DatabaseName, 'Data Source=SRVBCSQL;Initial Catalog=BCMOEHS180;Integrated Security=SSPI;');
    //     SetDefaultTableConnection(TableConnectionType::ExternalSQL, DatabaseName);
    // end;
}
