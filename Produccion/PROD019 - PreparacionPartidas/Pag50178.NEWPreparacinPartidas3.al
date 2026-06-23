page 50178 "NEW Preparación Partidas 3"
{
    // 167 12.05.20 VCC Creación page.
    // 207 16.09.20 VCC Añadir impresión.

    PageType = Card;
    SourceTable = 50063;
    Caption = 'NEW Picking 3';

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Nº Partida"; "Nº Partida")
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Fecha; Fecha)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Usuario; Usuario)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
            }
            part(Componentes; 50179)
            {
                SubPageLink = "Nº Partida" = FIELD("Nº Partida");
                ApplicationArea = All;
                Caption = 'Components';
            }
            part(Detalle; 50197)
            {
                Provider = Componentes;
                SubPageLink = "Nº Partida" = FIELD("Nº Partida"),
                              Producto = FIELD(Producto);
                ApplicationArea = All;
                Caption = 'Details';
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
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        CabeceraPartida: Record 50063;
                        CalcConsumption: Report 50081;
                        ProductionJrnlMgt: Codeunit 5510;
                        ProductionOrderPage: Record 5405;
                        ConsumosDisponibles: Record 50055;
                        ManufacturingSetup: Record 99000765;
                        codComponente: Code[20];
                        codVariante: Code[20];
                        PartidaComponentes: Record 50065;
                        ProductionJnl: Page 50180;
                        CompanyInfo: Record "Company Information";
                        VerProd: Page "Verificacion Producto Partida";
                        Text001: Label 'You are going to make a transfer of a product that has already been completed.';
                        Text002: Label 'The scanned product code and the product code to be prepared do not match';
                    begin
                        codComponente := CurrPage.Componentes.PAGE.GetComponent;
                        //-254
                        //codVariante := CurrPage.Componentes.PAGE.GetVariant;
                        //+254
                        //control procesado
                        //-254
                        //PartidaComponentes.GET("Nº Partida",codComponente,codVariante);
                        PartidaComponentes.GET("Nº Partida", codComponente);
                        //+254
                        //PartidaComponentes.TESTFIELD(Completado, FALSE);
                        if PartidaComponentes.Completado then
                            Message(Text001);

                        //COMPROBACIÓN CON PISTOLA CÓDIGO DE BARRAS DE PRODUCTO
                        CompanyInfo.get();
                        if CompanyInfo."Verificación Producto Partida" then begin
                            if VerProd.RunModal() = Action::OK then begin
                                if codComponente <> VerProd.GetItem() then
                                    Error(Text002);
                            end;
                        end;

                        ManufacturingSetup.GET;
                        //calcular los consumos
                        CLEAR(CalcConsumption);
                        CalcConsumption.InitializeRequestTABLETS(WORKDATE, 1, ManufacturingSetup."Componentes en Almacén", '', FALSE, '');
                        CalcConsumption.SetTemplateAndBatchNameComsuption(ManufacturingSetup."Libro diario Consumos", ManufacturingSetup."Sección diario Consumos", 10000, '');
                        CalcConsumption.SetComponentePartida(codComponente, "Nº Partida", codVariante);
                        CalcConsumption.SetCompletado(PartidaComponentes.Completado);
                        CalcConsumption.USEREQUESTPAGE(FALSE);
                        CalcConsumption.RUNMODAL;
                        COMMIT;


                        //ejecutar diario consumos
                        CLEAR(ProductionJrnlMgt);
                        //ProductionJrnlMgt.HandlingComsuptionPARTIDAS("Nº Partida", codComponente, codVariante);
                        ManufacturingSetup.Get();
                        Clear(ProductionJnl);
                        ProductionJnl.Setup('', '', "Nº Partida", codComponente, codVariante, 20181212D);
                        ProductionJnl.RunModal();


                    end;
                }
                action(Imprimir)
                {
                    Caption = 'Print';
                    Image = Print;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        PreparacioPartida: Record 50063;
                    begin
                        //-207
                        PreparacioPartida.RESET;
                        PreparacioPartida.SETRANGE("Nº Partida", Rec."Nº Partida");
                        REPORT.RUN(50115, TRUE, FALSE, PreparacioPartida);
                        //+207
                    end;
                }
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        CabeceraPartida: Record 50063;
    begin
    end;
}

