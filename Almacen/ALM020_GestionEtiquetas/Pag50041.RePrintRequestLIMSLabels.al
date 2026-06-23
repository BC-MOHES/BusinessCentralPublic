/// <summary>
/// Print Request LIMS Labels (ID 50041).
/// </summary>
page 50041 "RePrint Request LIMS Labels"
{
    Caption = 'Request LIMS Labels';
    PageType = List;
    SourceTable = "BARTENDER_REQUESTS_ITEMS";
    //SourceTableView = where(PRINTED = filter('PRINTED'));
    Editable = false;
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
                }
                // field(ORIGSTS; Rec.ORIGSTS)
                // {
                //     ApplicationArea = All;
                // }
                // field(ID; Rec.ID)
                // {
                //     ApplicationArea = All;
                // }
                field(MATCODE; Rec.MATCODE)
                {
                    ApplicationArea = All;
                }
                field(MATNAME; Rec.MATNAME)
                {
                    ApplicationArea = All;
                }
                field(BATCHNO; Rec.BATCHNO)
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
                // field(ORDERS_INV_LAB_COMMENT; Rec.ORDERS_INV_LAB_COMMENT)
                // {
                //     ApplicationArea = All;
                // }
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
            action("RePrint Request")
            {
                ApplicationArea = All;
                Caption = 'RePrint Request', comment = 'RePrint Request lines selected"';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = PrintCheck;
                Visible = BoolReprint;

                trigger OnAction()
                var
                    Cod50001: Codeunit 50001;
                    ReprintLims: Record BARTENDER_REQUESTS_ITEMS;
                    CabSol: Record "Cab. solicitud aprobación QA";
                    LinSol: Record "Lin. solicitud aprobación QA";
                    Cod50000: Codeunit 50000;
                    Contador: Integer;
                    SolicitarMotivoReimpresion: Page "Solicitar observaciones";
                    MotivoReimpresion: Text;
                    Text001: Label 'Are you sure you want to reprint the selected labels?';
                    Text002: Label 'Canceled process';
                    Text003: Label 'Reason for reprint empty';
                    Text004: Label 'Reprint request submitted';
                begin
                    if Confirm(Text001, false) then begin
                        SolicitarMotivoReimpresion.LOOKUPMODE := TRUE;
                        SolicitarMotivoReimpresion.SetVisibilityMotivoReimpresion();
                        IF SolicitarMotivoReimpresion.RUNMODAL = ACTION::LookupOK THEN begin
                            MotivoReimpresion := SolicitarMotivoReimpresion.GetMotivoReimpresion();
                        end
                        else
                            Error(Text002);

                        if MotivoReimpresion = '' then
                            Error(Text003);

                        // Rec.TestField("Deletion Reason");
                        CurrPage.SetSelectionFilter(ReprintLims);
                        // Cod50001.SolicitarReimpresionLIMS(Rec);
                        // Message('Solicitud de reimpresión de etiquetas enviada');
                        // CREAR UNA LÍNEA DE SOLICITUD DE QA POR CADA UNA DE LAS GENERADAS
                        //CREAR SOLICITUD DE QA DE TIPO ESTRUCTURA DE PRODUCCIÓN
                        CabSol.Init();
                        CabSol.No := '';
                        CabSol.Insert(true);
                        Contador := 10000;
                        if ReprintLims.FindSet() then begin
                            repeat
                                LinSol.Reset();
                                LinSol.Init();
                                LinSol.No := CabSol.No;
                                LinSol."Nº línea" := Contador;
                                LinSol."Type Line" := LinSol."Type Line"::"Reprint LIMS";
                                LinSol."Nº línea" := ReprintLims.ORIGREC;
                                LinSol.Observaciones := MotivoReimpresion;
                                LinSol.Insert(true);
                                Contador += 10000;
                            until ReprintLims.Next() = 0;
                        end;

                        Cod50000.LanzarPropuestaQA(CabSol);
                        Message(Text004);
                    end
                    else
                        Error(Text002);

                end;
            }
            action("Print 0 Label")
            {
                ApplicationArea = All;
                Caption = 'Print 0 Label';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Print;
                Visible = BoolPrint;

                trigger OnAction()
                var
                    LimsLabel: Record "BARTENDER_REQUESTS_ITEMS";
                begin
                    CurrPage.SetSelectionFilter(LimsLabel);
                    if LimsLabel.FindSet() then begin
                        repeat
                            LimsLabel.PRINTED := 'PENDING';
                            LimsLabel.Modify();
                        until LimsLabel.Next() = 0;
                    end;
                end;
            }
        }
    }

    var
        BoolReprint: Boolean;
        BoolPrint: Boolean;

    procedure SetReprint()
    begin
        BoolReprint := true;
    end;

    procedure SetPrint()
    begin
        BoolPrint := true;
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
