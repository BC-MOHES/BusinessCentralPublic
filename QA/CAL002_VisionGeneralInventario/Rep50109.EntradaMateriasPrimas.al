report 50109 "Entrada materias primas"
{
    // 105 26.06.19 VCC: Creación informe.
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/QA/CAL002_VisionGeneralInventario/EntradaMateriasPrimas.rdl';
    Caption = 'Raw materials input';


    dataset
    {
        dataitem("Item Ledger Entry"; 32)
        {
            DataItemTableView = SORTING("Lot No.", "Item No.", "Entry Type")
                                WHERE("Entry Type" = CONST(Purchase),
                                      "Document Type" = CONST("Purchase Receipt"));
            RequestFilterFields = "Posting Date", "Item No.", "Lot No.";
            column(CurrReportPageNoCaption; CurrReportPageNoCaptionLbl)
            {
            }
            column(Logo; CompanyInfo.Picture)
            {
            }
            column(LogoNew; CompanyInfo.NewLogo)
            {
            }
            column(LogoVisibility; CompanyInfo.ActivarNewLogo)
            {

            }
            column(Titulo; Titulo)
            {
            }
            column(LOTE; LOTE)
            {
            }
            column(FECHA_ENTRADA; FECHA_ENTRADA)
            {
            }
            column(PRODUCTO; PRODUCTO)
            {
            }
            column(PEDIDO; PEDIDO)
            {
            }
            column(PROVEEDOR_FAB; PROVEEDOR)
            {
            }
            column(LOTE_PROV; LOTE_PROV)
            {
            }
            column(KGS; KGS)
            {
            }
            column(ENVASES_TOTAL; ENVASES)
            {
            }
            column(KGS_ENV; KGS_ENV)
            {
            }
            column(DESC_ENV; DESC_ENV)
            {
            }
            column(RECEPCION; RECEPCION)
            {
            }
            column(ETIQUETADO; ETIQUETADO)
            {
            }
            column(AROPB_RECHA; AROPB_RECHA)
            {
            }
            column(LotNo; "Item Ledger Entry"."Lot No.")
            {
            }
            column(PostingDate; FORMAT("Item Ledger Entry"."Posting Date"))
            {
            }
            column(ItemNo; "Item Ledger Entry"."Item No.")
            {
            }
            column(Name; Item.Description)
            {
            }
            column(NoPedido; PurchRcptHeader."Order No.")
            {
            }
            column(UserId; RecUserId)
            {
            }
            column(Proveedor; PurchRcptHeader."Buy-from Vendor No.")
            {
            }
            column(LoteProv; LotNoInformation."External Lot No.")
            {
            }
            column(Cantidad; "Item Ledger Entry".Quantity)
            {
            }
            column(Envases; LotNoInformation."Nº Envases almacén")
            {
            }
            column(KG_ENVASE; ItemVariant."Cdad. por envase")
            {
            }
            column(Desc_Envase; ItemVariant.Code)
            {
            }

            trigger OnAfterGetRecord()
            begin
                IF "Item Ledger Entry"."Lot No." = '' THEN
                    CurrReport.SKIP;
                Item.GET("Item No.");
                IF NOT PurchRcptHeader.GET("Document No.") THEN
                    PurchRcptHeader.INIT;
                IF NOT LotNoInformation.GET("Item No.", "Variant Code", "Lot No.") THEN
                    LotNoInformation.INIT;

                IF NOT ItemVariant.GET("Item No.", "Variant Code") THEN
                    ItemVariant.INIT;

                if "Item Ledger Entry"."Usuario RFID" <> '' then
                    RecUserId := "Item Ledger Entry"."Usuario RFID"
                else
                    RecUserId := PurchRcptHeader."User ID";
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo.GET;
                CompanyInfo.CalcFields(Picture);
                CompanyInfo.CalcFields(NewLogo);
            end;

        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }


    var
        Item: Record 27;
        PurchRcptHeader: Record 120;
        LotNoInformation: Record 6505;
        ItemVariant: Record 5401;
        CompanyInfo: Record 79;
        CurrReportPageNoCaptionLbl: Label 'Page';
        Titulo: Label 'ENTRY LIST OF RAW MATERIALS';
        LOTE: Label 'LOT NO.';
        FECHA_ENTRADA: Label 'POSTING DATE';
        PRODUCTO: Label 'CODE AND PRODUCT NAME';
        PEDIDO: Label 'ORDER';
        PROVEEDOR: Label 'VENDOR / MANUFACTURER';
        LOTE_PROV: Label 'VENDOR/MANUFACTURER LOT NO.';
        KGS: Label 'TOTAL KG';
        ENVASES: Label 'NO. OF CONTAINERS';
        KGS_ENV: Label 'KG/CONTAINER';
        DESC_ENV: Label 'CONTAINER DESCRIPTION';
        RECEPCION: Label 'RECEPTION AND REGISTRATION (Sign and Date)';
        ETIQUETADO: Label 'LABELING AND MATERIAL ENTRY (Sign and Date)';
        AROPB_RECHA: Label 'aproveed/rejected';
        RecUserId: Code[50];
}

