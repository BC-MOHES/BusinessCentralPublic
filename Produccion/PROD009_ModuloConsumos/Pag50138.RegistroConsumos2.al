page 50138 "Registro consumos 2"
{
    // 058 VCC 21.03.19

    Caption = 'INSERT PRODUCTION ORDER';

    layout
    {
        area(content)
        {
            field(NoOP; NoOP)
            {
                Caption = 'Production Order No.';

                trigger OnValidate()
                var
                    ProductionOrder: Record 5405;
                begin
                    IF NoOP <> '' THEN
                        WITH ProductionOrder DO BEGIN
                            SETRANGE(Status, ProductionOrder.Status::Released);
                            SETRANGE("No.", NoOP);
                            IF NOT FINDSET THEN
                                ERROR(Text001, NoOP);
                        END;
                end;

                trigger OnLookup(var Text: Text): Boolean
                var
                    ItemVariant: record "Item Variant";
                    ProductionOrder: Record "Production Order";
                begin

                    ProductionOrder.SetRange("Order Structure Type", ProductionOrder."Order Structure Type"::"Manufacturing Structure");
                    //-->INC0000159
                    ProductionOrder.SetFilter("Verificado por", '<>%1', '');
                    //<--INC000159
                    IF PAGE.RUNMODAL(0, ProductionOrder) = ACTION::LookupOK THEN
                        NoOP := ProductionOrder."No.";

                end;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action(Aceptar)
                {
                    Caption = 'Accept';
                    Image = NextSet;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        RegistroConsumos2: Page 50138;
                        ProductionOrder: Record 5405;
                        CalcConsumption: Report 50081;
                        ProdOrderLine: Record 5406;
                        ProductionJrnlMgt: Codeunit 5510;
                        ProductionOrderPage: Record 5405;
                        PreparacionPartidas3: Page 50122;
                        PostConsumption: Report 50083;
                        ConsumosDisponibles: Record 50055;
                        Text001: Label 'No OP consumption can be made if the picking has not been validated.';
                    begin



                        //se traspasa al botón de la page e RegsitroConsumos2
                        ProductionOrder.GET(ProductionOrder.Status::Released, GetOP);
                        ProdOrderLine.GET(ProductionOrder.Status::Released, GetOP, 10000);
                        COMMIT;

                        //VERIFICAR SI ESTÁ VALIDADA LA OP
                        if ProductionOrder."Verificado por" = '' then
                            Error(Text001);

                        PreparacionPartidas3.NumeroOrdenProduccion(ProductionOrder."No.");
                        PreparacionPartidas3.SetUsuario(g_codUsuario);
                        PreparacionPartidas3.LOOKUPMODE := TRUE;
                        IF PreparacionPartidas3.RUNMODAL <> ACTION::LookupOK THEN
                            EXIT;

                        //+058
                    end;
                }
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF (CloseAction = ACTION::LookupOK) AND (NoOP = '') THEN
            ERROR(Text002);
    end;

    var
        NoOP: Code[20];
        Text001: Label 'Production Order doenst exists';
        Text002: Label 'No Production Order number reported.';
        g_codUsuario: code[50];

    procedure GetOP(): Code[20]
    begin
        EXIT(NoOP);
    end;

    procedure SetUsuario(codPrmUsuario: code[50])
    begin
        g_codUsuario := codPrmUsuario;
    end;
}

