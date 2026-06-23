page 50132 "BC Scanner"
{
    PageType = CardPart;
    layout
    {
        area(Content)
        {
            usercontrol(StartScanner; "BC StartScanner")
            {
                ApplicationArea = All;
                trigger ScannerReady()

                begin
                    CurrPage.StartScanner.StartScanner();
                end;

                trigger ScanComplete(Result: Text)
                var
                    PurchLine: Record "Purchase Line";
                    Item: Record Item;
                    ItemFoundMessage: Label 'Item with GTIN %1 found from PO. Ordered Quantity is: %2.';
                    ItemNotFoundMessage: Label 'Sorry, item with GTIN %1 not found on this PO.';
                    Text001: Label 'You are not authorized to consume %1';
                    Text002: Label 'Welcome %1';
                    UsuarioRFID: Record "Usuarios RFID";

                    RegistroConsumos2: Page 50138;
                    ProductionOrder: Record 5405;
                    CalcConsumption: Report 50081;
                    ProdOrderLine: Record 5406;
                    ProductionJrnlMgt: Codeunit 5510;
                    ProductionOrderPage: Record 5405;
                    PreparacionPartidas3: Page 50122;
                    PostConsumption: Report 50083;
                    ConsumosDisponibles: Record 50055;
                    RegistroConsumos1: Page 50149;
                    g_codUsuario: Text[50];
                begin
                    Item.SetRange(GTIN, Result);
                    if not UsuarioRFID.Get(Result) then begin
                        Error(Text001, Result);
                        //CurrPage.Close();
                    end
                    else begin
                        Message(Text002, UsuarioRFID."Full Name");
                        CurrPage.Close();
                        g_codUsuario := UsuarioRFID."User Name";

                        //SI ES CONSUMOS MMPP HACE REGISTROCONSUMOS2
                        if BoolAux then begin
                            //-058
                            RegistroConsumos2.LOOKUPMODE := TRUE;
                            RegistroConsumos2.SetUsuario(g_codUsuario);
                            IF RegistroConsumos2.RUNMODAL <> ACTION::LookupOK THEN
                                EXIT;

                            //se traspasa al botón de la page e RegsitroConsumos2
                            ProductionOrder.GET(ProductionOrder.Status::Released, RegistroConsumos2.GetOP);
                            ProdOrderLine.GET(ProductionOrder.Status::Released, RegistroConsumos2.GetOP, 10000);
                            COMMIT;

                            PreparacionPartidas3.NumeroOrdenProduccion(ProductionOrder."No.");
                            PreparacionPartidas3.LOOKUPMODE := TRUE;
                            IF PreparacionPartidas3.RUNMODAL <> ACTION::LookupOK THEN
                                EXIT;

                            //+058
                        end
                        else begin

                            RegistroConsumos1.SetUsuario(g_codUsuario);
                            RegistroConsumos1.LOOKUPMODE := TRUE;
                            IF RegistroConsumos1.RUNMODAL <> ACTION::LookupOK THEN
                                EXIT;
                        end;

                    end;


                end;
            }
        }
    }

    var
        BoolAux: Boolean;
        BoolAux2: Boolean;

    procedure SetConsumo(VarBoolAux: Boolean)
    begin
        BoolAux := VarBoolAux;
    end;

    procedure SetFiltros(VarBoolAux2: Boolean)
    begin
        BoolAux2 := VarBoolAux2;
    end;
}