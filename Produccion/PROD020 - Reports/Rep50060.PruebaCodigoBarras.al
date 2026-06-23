report 50060 "Prueba Codigo Barras"
{
    DefaultLayout = Word;
    WordLayout = './MIGRACION NAV-BC/Produccion/PROD020 - Reports/PruebaCodigoBarras.docx';
    UsageCategory = ReportsAndAnalysis;


    Caption = 'Prueba Codigo Barras';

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
            column(Barcode; EncodedText)
            {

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

    var
        EncodedText: Text;
}