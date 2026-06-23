page 50174 "RFID Scanner"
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
                    Text001: Label 'You are not authorized to perform this operation (You do not have an RFID user)';
                    Text002: Label 'Welcome %1';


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
                begin
                    Item.SetRange(GTIN, Result);
                    if not UsuarioRFID.Get(Result) then begin
                        Error(Text001);
                        CurrPage.Close();
                    end
                    else begin
                        //Message(Text002, UsuarioRFID."Full Name");
                        UsuarioRFID.Get(Result);
                        Usuario := UsuarioRFID."User Name";
                        RecResult := UsuarioRFID."Identification Code";
                        RecProductionValidation := UsuarioRFID."Production Validation";
                        RecStructureValidation := UsuarioRFID."Apto/a Estructuras Producción";
                        RecUsuarioServicio := true;
                        RecGroup := UsuarioRFID."User Group";
                        RecLevel := UsuarioRFID."User Level";
                        CurrPage.Close();
                    end;


                end;
            }
        }
    }

    var
        BoolAux: Boolean;
        Usuario: Text[80];
        RecResult: Code[30];
        RecProductionValidation: Boolean;
        RecStructureValidation: Boolean;
        RecUsuarioServicio: Boolean;
        RecGroup: Code[30];
        RecLevel: option;
        UsuarioRFID: Record "Usuarios RFID";

    procedure SetConsumo(VarBoolAux: Boolean)
    begin
        BoolAux := VarBoolAux;
    end;

    procedure GetUsuario(): Text[80]
    begin
        exit(Usuario);
    end;

    procedure GetRFID(): Code[30]
    begin
        exit(RecResult);
    end;

    procedure GetGroup(): Code[30]
    begin
        exit(RecGroup);
    end;

    procedure GetUsuarioRFID(): Record "Usuarios RFID"
    begin
        exit(UsuarioRFID);
    end;

    procedure ProductionValidation(): Boolean
    begin
        exit(RecProductionValidation);
    end;

    procedure StructureValidation(): Boolean
    begin
        exit(RecStructureValidation);
    end;

    procedure UsuarioServicio(): Boolean
    begin
        exit(RecUsuarioServicio);
    end;
}