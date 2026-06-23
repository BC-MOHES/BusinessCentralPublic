/// <summary>
/// Page Logística (ID 50153).
/// </summary>
page 50153 "Logística"
{

    Caption = 'Logística';
    PageType = Card;
    SourceTable = "Logística";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field';
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field';
                    ApplicationArea = All;
                }
                field("Apertura de factura"; Rec."Apertura de factura")
                {
                    ToolTip = 'Specifies the value of the Apertura de factura field';
                    ApplicationArea = All;
                }
                field("Emisión Pre-Packing"; Rec."Emisión Packing New")
                {
                    ToolTip = 'Specifies the value of the Emisión Packing field';
                    ApplicationArea = All;
                }
                field("Solicitud fletes"; Rec."Solicitud fletes")
                {
                    ToolTip = 'Specifies the value of the Solicitud fletes field';
                    ApplicationArea = All;
                }
                field("Instrucciones a transitarios"; Rec."Instrucciones a transitarios")
                {
                    ToolTip = 'Specifies the value of the Instrucciones a transitarios field';
                    ApplicationArea = All;
                }
                field("Documentación ADR"; Rec."Documentación ADR")
                {
                    ToolTip = 'Specifies the value of the Documentación ADR field';
                    ApplicationArea = All;
                }
                field("Albaran de salida"; Rec."Albaran de salida")
                {
                    ToolTip = 'Specifies the value of the Albaran de salida field';
                    ApplicationArea = All;
                }
                field(Etiquetas; Rec.Etiquetas)
                {
                    ToolTip = 'Specifies the value of the Etiquetas field';
                    ApplicationArea = All;
                }
                field("Emisión factura"; Rec."Emisión factura")
                {
                    ToolTip = 'Specifies the value of the Emisión factura field';
                    ApplicationArea = All;
                }
                field(COA; Rec.COA)
                {
                    ToolTip = 'Specifies the value of the COA field';
                    ApplicationArea = All;
                }
                field(Nacionales; Rec.Nacionales)
                {
                    ToolTip = 'Specifies the value of the Nacionales field';
                    ApplicationArea = All;
                }
                field("Info shipping a clientes"; Rec."Info shipping a clientes")
                {
                    ToolTip = 'Specifies the value of the Info shipping a clientes field';
                    ApplicationArea = All;
                }
                field("Pre-Docs"; Rec."Pre-Docs")
                {
                    ToolTip = 'Specifies the value of the Pre-Docs field';
                    ApplicationArea = All;
                }
                field("Certificado de origen"; Rec."Certificado de origen")
                {
                    ToolTip = 'Specifies the value of the Certificado de origen field';
                    ApplicationArea = All;
                }
                field("Documento transporte"; Rec."Documento transporte")
                {
                    ToolTip = 'Specifies the value of the Documento transporte field';
                    ApplicationArea = All;
                }
                field("Certificado de seguro"; Rec."Certificado de seguro")
                {
                    ToolTip = 'Specifies the value of the Certificado de seguro field';
                    ApplicationArea = All;
                }
                field("Otros docs aduaneros"; Rec."Otros docs aduaneros")
                {
                    ToolTip = 'Specifies the value of the Otros docs aduaneros field';
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage();
    BEGIN
        IF NOT GET("Document Type", "No.") THEN
            INSERT;
    END;


}



