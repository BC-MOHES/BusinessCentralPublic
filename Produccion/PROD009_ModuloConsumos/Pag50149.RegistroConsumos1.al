page 50149 "Registro consumos 1"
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
                    ProductionOrder.SetFilter("Verificado por", '<>%1', '');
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
                    ProductionOrder: Record 5405;
                    CalcConsumption: Report 50081;
                    ProdOrderLine: Record 5406;
                    ProductionJrnlMgt: Codeunit 5510;
                    ProductionOrderPage: Record 5405;
                    PreparacionPartidas3: Page "NEW Preparación Partidas 3";
                    PostConsumption: Report 50083;
                    ConsumosDisponibles: Record 50055;
                    ManufacturingSetup: Record 99000765;
                    ProductionJnl: Page "Consumo cubas";
                    Text001: Label 'No Production Order consumption can be made if the item has not been validated.';
                begin
                    ProductionOrder.GET(ProductionOrder.Status::Released, GetOP);
                    ProdOrderLine.GET(ProductionOrder.Status::Released, GetOP, 10000);
                    COMMIT;

                    //VERIFICAR SI ESTÁ VALIDADA LA OP
                    if ProductionOrder."Verificado por" = '' then
                        Error(Text001);

                    //calcular los consumos
                    ManufacturingSetup.GET;
                    CLEAR(CalcConsumption);
                    //CalcConsumption.InitializeRequestTABLETS(WORKDATE,1,ManufacturingSetup."Almacén producción",ProductionOrder."No.");
                    CalcConsumption.InitializeRequestTABLETS(WORKDATE, 1, ManufacturingSetup."Components at Location", ProductionOrder."No.", TRUE, g_codUsuario);
                    CalcConsumption.SetTemplateAndBatchNameComsuption(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", ProdOrderLine."Line No.", ProductionOrder."No.");
                    CalcConsumption.USEREQUESTPAGE(FALSE);
                    CalcConsumption.RUNMODAL;
                    COMMIT;

                    //ejecutar diario consumos
                    CLEAR(ProductionJrnlMgt);
                    //ProductionJrnlMgt.HandlingPostComsuptionTABLETS(ProductionOrder,ProdOrderLine."Line No.",ManufacturingSetup."Libro diario Consumos Cubas",ManufacturingSetup."Sección diario Consumos Cubas");
                    ManufacturingSetup.GET;
                    CLEAR(ProductionJnl);
                    ProductionJnl.Setup(ManufacturingSetup."Libro diario Consumos Cubas", ManufacturingSetup."Sección diario Consumos Cubas", ProductionOrder, ProdOrderLine."Line No.", WORKDATE);
                    ProductionJnl.RUNMODAL;
                    CurrPage.CLOSE;
                end;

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
        Text001: Label 'Production Order number %1 does not exist.';
        Text002: Label 'No OP number reported.';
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

