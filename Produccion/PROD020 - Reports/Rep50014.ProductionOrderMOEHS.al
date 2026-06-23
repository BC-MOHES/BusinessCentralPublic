report 50014 "Production Order MOEHS"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Produccion/PROD020 - Reports/OrdenProduccionMOEHSNew.rdl';
    UsageCategory = ReportsAndAnalysis;
    PdfFontEmbedding = Yes;

    Caption = 'Production Order MOEHS';

    dataset
    {
        dataitem("Production Order"; 5405)
        {
            RequestFilterFields = "No.", Status;
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(PO_NO; "Production Order"."No.")
            {
                IncludeCaption = true;
            }
            column(PO_Desc; "Production Order".Description)
            {
                IncludeCaption = true;
            }
            column(PO_Meth; "Production Order"."Description 2")
            {
                IncludeCaption = true;
            }
            column(PO_Lot; "Production Order"."Lot No.")
            {
                IncludeCaption = true;
            }
            column(PO_INo; "Production Order"."Source No.")
            {
                IncludeCaption = true;
            }
            column(PO_Stru; "Production Order"."Production Structure No.")
            {
            }
            column(Barcode; "Production Order"."No.")
            {

            }
            dataitem("Prod. Order Component"; 5407)
            {
                DataItemLink = "Prod. Order No." = FIELD("No.");
                column(POL_No; "Prod. Order Component"."Prod. Order No.")
                {
                    IncludeCaption = true;
                }
                column(POL_LNo; "Prod. Order Component"."Line No.")
                {
                    IncludeCaption = true;
                }
                column(POL_INo; "Prod. Order Component"."Item No.")
                {
                    IncludeCaption = true;
                }
                column(Variant_Code; "Prod. Order Component"."Variant Code")
                {
                    IncludeCaption = true;
                }
                column(POL_Desc; "Prod. Order Component".Description)
                {
                    IncludeCaption = true;
                }
                column(POL_Quan; "Prod. Order Component"."Expected Quantity")
                {
                    IncludeCaption = true;
                }
                column(POL_UM; "Prod. Order Component"."Unit of Measure Code")
                {
                    IncludeCaption = true;
                }
                column(POL_Pos; "Prod. Order Component".Position)
                {
                    IncludeCaption = true;
                }
            }

            trigger OnAfterGetRecord()
            var
                BarcodeString: Text;
                BarcodeSymbology: Enum "Barcode Symbology";
                BarcodeFontProvider: Interface "Barcode Font Provider";
            begin
                BarcodeFontProvider := Enum::"Barcode Font Provider"::IDAutomation1D;

                BarcodeSymbology := Enum::"Barcode Symbology"::Code39;

                BarcodeString := "Production Order"."No.";

                BarcodeFontProvider.ValidateInput(BarcodeString, BarcodeSymbology);

                EncodedText := BarcodeFontProvider.EncodeFont(BarcodeString, BarcodeSymbology);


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
        lblCodFR = 'PO Code';
        lblCodCost = 'Cost Code';
        lblNoFr = 'PO. No.';
        lblLotNo = 'Batch No.';
        lblMP = 'Raw Materials';
        lblQtyStd = 'Standard';
        lblQtyPrep = 'Prepare Quantity';
        lblLot = 'Batch';
        lblQtyReal = 'Real Quantity';
        lblFirm = 'Date/Signature';
    }

    var
        CompanyInfo: Record 79;
        EncodedText: Text;
}

