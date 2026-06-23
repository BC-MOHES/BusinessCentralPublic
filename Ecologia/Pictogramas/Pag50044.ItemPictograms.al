page 50044 "Item Pictograms"
{

    ApplicationArea = All;
    Caption = 'Item Pictograms';
    PageType = List;
    SourceTable = "Item Pictograms";
    UsageCategory = Documents;
    DataCaptionFields = Item;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Type; Type)
                {
                    ApplicationArea = All;
                }
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Pictogram Code"; Rec."Pictogram Code")
                {
                    ApplicationArea = All;
                }
                field("Pictogram Description"; Rec."Pictogram Description")
                {
                    ApplicationArea = All;
                }
                field("Pictogram Picture"; "Pictogram Picture")
                {
                    ApplicationArea = All;

                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcImage();
    end;

    PROCEDURE CalcImage();
    VAR
        VarPicto: Record "Pictogramas GHS/SGA";
        InS: InStream;
        OutS: OutStream;
    BEGIN
        // Si ya tiene imagen, no la recalculo (evitas sobreescritura)
        IF NOT "Pictogram Picture".HASVALUE THEN BEGIN

            IF VarPicto.GET("Pictogram Code") THEN BEGIN
                VarPicto.CALCFIELDS(Image);

                IF VarPicto.Image.HASVALUE THEN BEGIN
                    VarPicto.Image.CREATEINSTREAM(InS);
                    "Pictogram Picture".CREATEOUTSTREAM(OutS);
                    COPYSTREAM(OutS, InS);
                    MODIFY; // Guarda la imagen calculada
                END;
            END;
        END;
    END;

}
