page 50028 "Imagen Card Part"
{
    Caption = 'Imagen Card Part';
    DeleteAllowed = true;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "Imagenes pedidos";

    layout
    {
        area(Content)
        {
            field(ImageCount; ImageCount)
            {
                ApplicationArea = All;
                ShowCaption = false;
                Editable = false;
            }

            field(Imagen; Imagen)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Imagen del pedido de venta';
            }

        }
    }

    actions
    {
        area(processing)
        {

            action(Siguiente)
            {
                ApplicationArea = All;
                Caption = 'Siguiente';
                Image = NextRecord;

                trigger OnAction()
                begin
                    Rec.Next(1);
                end;
            }
            action(Anterior)
            {
                ApplicationArea = All;
                Caption = 'Anterior';
                Image = PreviousRecord;

                trigger OnAction()
                begin
                    Rec.Next(-1);
                end;
            }
            action(EliminarImagen)
            {
                ApplicationArea = All;
                Caption = 'Eliminar';
                Image = Delete;

                trigger OnAction()
                begin
                    DeleteItemPicture;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    var
        ItemPictureGallery: Record "Imagenes pedidos";
    begin
        ImageCount := '';
        ItemPictureGallery.Reset();
        ItemPictureGallery.SetRange("No. pedido", Rec."No. pedido");
        if ItemPictureGallery.Count > 0 then
            ImageCount := Format(Rec.Secuencia) + ' / ' + Format(ItemPictureGallery.Count)
        else
            ImageCount := '0 / 0';
    end;

    var
        ImageCount: Text[100];
        DeleteImageQst: Label '¿Està seguro/a de eliminar la imagen?';
        NothingDel: Label 'Nada a eliminar';

    procedure DeleteItemPicture()
    var
        RecImagenesPedidos: Record "Imagenes pedidos";
    begin
        if not Confirm(DeleteImageQst) then
            exit;
        Rec.SetRange("No. pedido", Rec."No. pedido");
        Rec.SetRange(Secuencia, Rec.Secuencia);
        if Rec.FindFirst() then begin
            Clear(Rec.Imagen);
            Rec.Delete();
            ResetOrdering();
            Rec.SetRange("No. pedido", Rec."No. pedido");
            Rec.SetRange(Secuencia, Rec.Secuencia + 1);
            if Rec.FindFirst() then
                exit
            else
                ImageCount := '0 / 0';

        end
        else begin
            Message(NothingDel);
        end;

    end;

    local procedure ResetOrdering()
    var
        ItemPictureGallery: Record "Imagenes pedidos";
        Ordering: Integer;
    begin
        Ordering := 1;
        ItemPictureGallery.Reset();
        ItemPictureGallery.SetRange("No. pedido", Rec."No. pedido");
        if ItemPictureGallery.FindFirst() then
            repeat
                ItemPictureGallery.Secuencia := Ordering;
                Ordering += 1;
                ItemPictureGallery.Modify();
            until ItemPictureGallery.Next() = 0;
    end;
}