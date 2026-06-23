page 50295 "Imagenes y Texto OCR"
{

    ApplicationArea = All;
    Caption = 'Imágenes y texto OCR';
    PageType = List;
    SourceTable = "Imagenes y Texto OCR";
    //SourceTableView = sorting("No Registro");
    Editable = false;
    //CardPageId = "Production Structure";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No. pedido"; "No. producto")
                {

                    ApplicationArea = All;
                }
                field("Tipo pedido"; "Matrícula vehículo")
                {
                    ApplicationArea = All;
                }
                field(Imagen; "Imagen Matrícula vehículo")
                {
                    ApplicationArea = All;
                }
                field(Imagen1; "Imagen Matrícula cisterna")
                {
                    ApplicationArea = All;
                }
                field(Imagen2; "Firma almacén")
                {
                    ApplicationArea = All;
                }
                field(Imagen3; "Firma chófer")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}