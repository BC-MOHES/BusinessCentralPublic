/// <summary>
/// Page CameraJS (ID 50030).
/// </summary>
page 50030 "CameraJS"
{
    PageType = Card;
    UsageCategory = Tasks;
    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;
    Editable = true;
    ApplicationArea = All;
    layout
    {
        area(Content)
        {
            group("Camara")
            {
                usercontrol(Camerajs; "Generic widget")
                {
                    ApplicationArea = All;
                    Visible = true;
                    trigger PhotoTaken(PhotoText: Text)
                    var
                        RecBDImagenes: Record "Imagenes pedidos";
                        OutStream: OutStream;
                        Base64Conv: Codeunit "Base64 Convert";
                    begin
                        RecBDImagenes.Init();
                        RecBDImagenes."No. pedido" := NoPedido;
                        RecBDImagenes."Tipo pedido" := TipoPedido;
                        //CALCULAR SECUENCIA DE IMAGENES DENTRO DE PEDIDO
                        RecBDImagenes.Secuencia := GetSecuencia(NoPedido) + 1;
                        RecBDImagenes.Imagen.CreateOutStream(OutStream);
                        Base64Conv.FromBase64(PhotoText.Remove(1, 22), OutStream);
                        RecBDImagenes.Insert;
                        if RecBDImagenes.count <> RecBDImagenes.Secuencia then
                            ResetOrdering(NoPedido);
                        CurrPage.update;
                    end;
                    //trigger WidgetLoaded();
                    //begin
                    //    CurrPage.Update(false);
                    //end;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Play)
            {
                Caption = 'Turn on Camera';
                Image = ViewDescription;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction();
                begin
                    CurrPage.Camerajs.PlayVideo();
                    CurrPage.Update(false);
                end;
            }
            action(Photo)
            {
                Caption = 'Take Photo';
                Image = Picture;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                trigger OnAction();
                begin
                    CurrPage.Camerajs.TakePhoto();
                    CurrPage.Update(false);
                end;
            }

        }
    }
    var
        TextWidget: Text;
        NoPedido: Code[20];
        TipoPedido: Option;

    /// <summary>
    /// SetNoPedido.
    /// </summary>
    /// <param name="NoPedidoAux">Code[20].</param>
    procedure SetNoPedido(NoPedidoAux: Code[20])
    begin
        NoPedido := NoPedidoAux;
    end;

    /// <summary>
    /// SetTipoPedido.
    /// </summary>
    /// <param name="TipoPedidoAux">Option.</param>
    procedure SetTipoPedido(TipoPedidoAux: Option)
    begin
        TipoPedido := TipoPedidoAux;
    end;

    procedure GetSecuencia(RecNoPedido: Code[20]): Integer
    var
        ImagenesPedido: Record "Imagenes pedidos";
    begin
        ImagenesPedido.Reset();
        ImagenesPedido.SetCurrentKey("No. pedido");
        ImagenesPedido.Ascending(true);
        ImagenesPedido.SetRange("No. pedido", RecNoPedido);
        if ImagenesPedido.FindLast() then begin
            exit(ImagenesPedido.Secuencia);
        end
        else
            exit(1);
    end;

    local procedure ResetOrdering(RecNoPedido: Code[20])
    var
        ItemPictureGallery: Record "Imagenes pedidos";
        Ordering: Integer;
    begin
        Ordering := 1;
        ItemPictureGallery.Reset();
        ItemPictureGallery.SetRange("No. pedido", RecNoPedido);
        if ItemPictureGallery.FindFirst() then
            repeat
                ItemPictureGallery.Secuencia := Ordering;
                Ordering += 1;
                ItemPictureGallery.Modify();
            until ItemPictureGallery.Next() = 0;
    end;


    trigger OnOpenPage();
    begin
    end;

}