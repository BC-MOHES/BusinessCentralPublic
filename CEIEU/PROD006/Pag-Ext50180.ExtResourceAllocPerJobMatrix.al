pageextension 50180 ExtResourceAllocPerJobMatrix extends "Resource Alloc. per Job Matrix"
{


    layout
    {
        addfirst(content)
        {
            group(ResourceContext)
            {
                Caption = 'Filtro de Recurso';
                Visible = false;

                field(ResourceFilterTxt; ResourceFilterTxt)
                {
                    ApplicationArea = All;
                    Caption = 'Recurso';
                    Editable = false;
                    ToolTip = 'Muestra el recurso por el que está filtrada la página.';
                }
            }
        }
        addafter("No.")
        {
            field(Description; Description)
            {
                ApplicationArea = All;
            }
        }
    }

    var
        ResourceFilterTxt: Text[100];

    trigger OnAfterGetCurrRecord()
    begin
        ResourceFilterTxt := Rec.GetFilter("Resource Filter");
    end;

    trigger OnOpenPage()
    var
        ResNo: Code[20];
    begin
        // Ejemplo: leer el filtro actual aplicado al Rec
        ResNo := Rec.GetFilter("Resource Filter");

        if ResNo <> '' then begin
            Rec.SetRange("Resource Filter", ResNo);
            CurrPage.Update(false);
        end;
    end;
}