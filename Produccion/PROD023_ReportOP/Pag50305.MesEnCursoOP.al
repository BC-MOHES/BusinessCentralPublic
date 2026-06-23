page 50305 "Mes en curso OP"
{
    Caption = 'Mes en curso OP';
    SourceTable = "Mes en Curso OP";
    SourceTableTemporary = true;
    UsageCategory = Lists;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;



    layout
    {
        area(content)
        {
            field("Empresa:"; g_Empresa)
            {
                ApplicationArea = All;
            }
            field("Usuario:"; g_Usuario)
            {
                ApplicationArea = All;
            }
            field("Fecha ejecucion:"; g_FechaEjecucion)
            {
                ApplicationArea = All;
            }

            field("Filtro fecha:"; StrSubstNo('%1 %2', g_MesFilt, format(g_AnoFilt)))
            {
                ApplicationArea = All;
            }
            field("Filtro valoracion:"; g_TipoValoracion)
            {
                ApplicationArea = All;
            }
            group("Totales")
            {
                group("En curso")
                {
                    field("Valor Consumo MP:"; g_KilosEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }


                    field("Horas:"; g_HorasEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }

                    field("Importe Horas:"; g_HorasImporteEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }

                    field("Real:"; g_RealEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }
                    field("DQO:"; g_DQOEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }

                    field("Importe DQO:"; g_DQOimporteEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }
                    field("Residuos:"; g_ResiduosEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }
                    field("Importe Residuos:"; g_ResiduosimporteEnCursoTotal)
                    {
                        ApplicationArea = All;
                    }
                }
                //     group("Acabado")
                //     {
                //         field("KilosA:"; g_KilosAcabadoTotal)
                //         {
                //             Caption = 'Kilos:';
                //             ApplicationArea = All;
                //         }
                //         field("KilosImporte:"; g_realAcabadoTotal)
                //         {
                //             Caption = 'Importe:';
                //             ApplicationArea = All;
                //         }
                //         field("HorasA:"; g_HorasAcabadasTotal)
                //         {
                //             Caption = 'Horas:';
                //             ApplicationArea = All;
                //         }
                //         field("HorasImporte:"; g_HorasimporteAcabadasTotal)
                //         {
                //             Caption = 'Importe Horas:';
                //             ApplicationArea = All;
                //         }
                //         field("DQOA:"; g_DQOAcabadoTotal)
                //         {
                //             Caption = 'DQO:';
                //             ApplicationArea = All;
                //         }
                //         field("DQOimporte:"; g_DQOimporteAcabadoTotal)
                //         {
                //             Caption = 'Importe DQO:';
                //             ApplicationArea = All;
                //         }
                //         field("ResiduosA:"; g_ResiduosAcabadoTotal)
                //         {
                //             Caption = 'Residuos:';
                //             ApplicationArea = All;
                //         }
                //         field("Residuosimporte:"; g_ResiduosIporteAcabadoTotal)
                //         {
                //             Caption = 'Importe Residuos:';
                //             ApplicationArea = All;
                //         }
                //     }

            }
            repeater(General)
            {
                field(Item; Item)
                {
                    Caption = 'Código';
                    ApplicationArea = All;
                }
                field("Descripción"; "Descripción")
                {
                    Caption = 'Producto';
                    ApplicationArea = All;
                }
                // field(Estado; Estado)
                // {
                //     ApplicationArea = All;
                // }
                field("Valor Consumo"; "Valor Consumo")
                {
                    ApplicationArea = All;
                    Caption = 'VALOR CONSUM MP';
                }

                field(Horas; Horas)
                {
                    ApplicationArea = All;
                }
                field("Horas importe"; "Horas importe")
                {
                    ApplicationArea = All;
                    Caption = 'Valor Horas';
                }

                field(Precio; Precio)
                {
                    ApplicationArea = All;
                    Caption = 'Real';
                }
                field(DQO; DQO)
                {
                    Caption = 'D.Q.O.';
                    ApplicationArea = All;
                }
                field("DQO Importe"; "DQO importe")
                {
                    ApplicationArea = All;
                    Caption = 'Valor D.Q.O.';
                }
                field(Residuos; Residuos)
                {
                    ApplicationArea = All;
                }
                field("Residuos importe"; "Residuos importe")
                {
                    ApplicationArea = All;
                    Caption = 'Valor Residuos';
                }
                field(Lotes; Lotes)
                {
                    ApplicationArea = All;
                }
            }
        }
    }



    actions
    {
        area(Processing)
        {
            // action("CalcularOLD")
            // {
            //     ApplicationArea = All;
            //     Caption = 'CalculateOLD';
            //     Image = Calculate;
            //     Promoted = true;
            //     PromotedOnly = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;


            //     trigger OnAction()
            //     var
            //         VarTemp: Record "Mes en Curso OP" temporary;
            //         FromDate: date;
            //         ToDate: date;
            //         ItemLedgEntry2: Record "Item Ledger Entry";
            //         ProductionOrderl: Record "Production Order";
            //         ProductionOrderTemp: record "Production Order" temporary;


            //         MonthFilt: Enum "Recurrence - Month";
            //         YearFilt: Integer;
            //         ItemLedgEntry: Record "Item Ledger Entry";
            //         LotesTotales: Text[2048];

            //         ProductionOrder: Record "Production Order";
            //         ProductionOrderLine: Record "Prod. Order Line";
            //         Item: Record Item;
            //         Valoracion: Option "PMIS","PMP","Last purchase price";
            //         CapacityLedgEntry: Record "Capacity Ledger Entry";
            //         RecHoras: Decimal;
            //         Filtros: Page "Fecha Retest";
            //         TempLotes: Record InfoLoteAlmacen temporary;
            //         TempOP: Record "Production Order" temporary;
            //         OP: Record "Production Order";
            //         OM: Record "Maintenance Order";
            //         UOM: Record "Item Unit of Measure";
            //         ItemResiduo: Record Item;
            //         Valueaddedcosts: Record "Value added costs";
            //         Text001: Label 'The report cannot be generated if there is no data';
            //     begin

            //         g_KilosEnCursoTotal := 0;
            //         g_KilosAcabadoTotal := 0;
            //         g_RealAcabadoTotal := 0;
            //         g_RealEnCursoTotal := 0;
            //         g_HorasEnCursoTotal := 0;
            //         g_HorasAcabadasTotal := 0;
            //         g_HorasImporteEnCursoTotal := 0;
            //         g_HorasImporteAcabadasTotal := 0;
            //         g_DQOEnCursoTotal := 0;
            //         g_DQOAcabadoTotal := 0;
            //         g_DQOImporteEnCursoTotal := 0;
            //         g_DQOImporteAcabadoTotal := 0;
            //         g_ResiduosEnCursoTotal := 0;
            //         g_ResiduosAcabadoTotal := 0;
            //         g_ResiduosImporteEnCursoTotal := 0;
            //         g_ResiduosIporteAcabadoTotal := 0;
            //         g_Usuario := UserId;
            //         g_Empresa := CompanyName;
            //         g_FechaEjecucion := Today;
            //         Rec.DeleteAll();


            //         // Pablo
            //         Filtros.SetVisibilityResumenCostesMes();
            //         if Filtros.RunModal() = Action::OK then begin
            //             MonthFilt := Filtros.GetMonth();
            //             YearFilt := Filtros.GetYear();
            //             Valoracion := Filtros.GetValoracion();
            //             g_MesFilt := MonthFilt;
            //             g_AnoFilt := YearFilt;
            //             g_TipoValoracion := Valoracion;


            //             FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            //             ToDate := CalcDate('<CM>', FromDate);
            //             if MonthFilt.AsInteger() = 0 then
            //                 Error('Hay que seleccionar el mes');

            //             //CÁLCULO DE LAS OPS QUE HAY QUE TENER EN CUENTA --> MOVIMIENTOS DE SALIDA O CONSUMO, MOVIMIENTOS DE HORAS, MOVIMIENTOS DE ORDENES DE MANTENIMIENTO
            //             //CONSUMOS Y SALIDAS
            //             ItemLedgEntry.RESET;
            //             ItemLedgEntry.SetFilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
            //             ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

            //             if ItemLedgEntry.FindSet() then begin
            //                 repeat
            //                     OP.Reset();
            //                     OP.SetRange("No.", ItemLedgEntry."Document No.");
            //                     if OP.FindFirst() then begin
            //                         if not TempOP.Get(OP.Status, OP."No.") then begin
            //                             TempOP.Init();
            //                             TempOP.Status := OP.Status;
            //                             TempOP.Description := op.Description;
            //                             TempOP."No." := OP."No.";
            //                             TempOP."Lot No." := OP."Lot No.";
            //                             TempOP."Source No." := OP."Source No.";
            //                             TempOP.Insert();
            //                         end;
            //                     end;
            //                 until ItemLedgEntry.Next() = 0;
            //             end;

            //             //ORDENES DE MANTENIMIENTO
            //             OM.RESET;
            //             OM.SETRANGE("Document Type", OM."Document Type"::"Maint. Order Archive");
            //             OM.setfilter("Prod. Order No.", '<>%1', '');
            //             OM.SetRange("Posting Date", FromDate, ToDate);
            //             IF OM.FindSet() THEN begin
            //                 if OM.FindSet() then begin
            //                     repeat
            //                         OP.Reset();
            //                         OP.SetRange("No.", OM."Prod. Order No.");
            //                         if OP.FindFirst() then begin
            //                             if not TempOP.Get(OP.Status, OP."No.") then begin
            //                                 TempOP.Init();
            //                                 TempOP.Status := OP.Status;
            //                                 TempOP.Description := op.Description;
            //                                 TempOP."No." := OP."No.";
            //                                 TempOP."Lot No." := OP."Lot No.";
            //                                 TempOP."Source No." := OP."Source No.";
            //                                 TempOP.Insert();
            //                             end;
            //                         end;
            //                     until OM.Next() = 0;
            //                 end;
            //             end;

            //             //HORAS
            //             CapacityLedgEntry.Reset();
            //             CapacityLedgEntry.SetFilter(Quantity, '<>%1', 0);
            //             CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //             if CapacityLedgEntry.FindSet() then begin
            //                 repeat
            //                     OP.Reset();
            //                     OP.SetRange("No.", CapacityLedgEntry."Document No.");
            //                     if OP.FindFirst() then begin
            //                         if not TempOP.Get(OP.Status, OP."No.") then begin
            //                             TempOP.Init();
            //                             TempOP.Status := OP.Status;
            //                             TempOP.Description := op.Description;
            //                             TempOP."No." := OP."No.";
            //                             TempOP."Lot No." := OP."Lot No.";
            //                             TempOP."Source No." := OP."Source No.";
            //                             TempOP.Insert();
            //                         end;
            //                     end;
            //                 until CapacityLedgEntry.Next() = 0;
            //             end;

            //             //COGEMOS LOTES
            //             TempOP.Reset();
            //             if TempOP.FindSet() then begin
            //                 repeat
            //                     if not templotes.Get(TempOP."Source No.", format(TempOP.Status.AsInteger()), TempOP."Lot No.", '') then begin
            //                         TempLotes.init;
            //                         TempLotes."Item No." := TempOP."Source No.";
            //                         TempLotes."Variant Code" := format(TempOP.Status.AsInteger());
            //                         TempLotes."Lot No." := TempOP."Lot No.";
            //                         TempLotes.insert;
            //                     end;
            //                 until TempOP.Next() = 0;
            //             end;

            //             //RECORREMOS TODAS LAS OPS QUE CUMPLEN CON LOS FILTROS
            //             TempOP.Reset();
            //             if TempOP.FindSet() then begin
            //                 repeat
            //                     if VarTemp.Get(TempOP."Source No.", Format(TempOP.Status.AsInteger())) then begin
            //                         //CÁLCULO KILOS
            //                         ItemLedgEntry.Reset();
            //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
            //                         ItemLedgEntry.SetRange("Document No.", TempOP."No.");
            //                         ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

            //                         if ItemLedgEntry.FindSet() then begin
            //                             repeat
            //                                 If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
            //                                     UOM.Reset();
            //                                     UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                     UOM.SetRange(Code, 'KG');
            //                                     if UOM.FindFirst() then
            //                                         VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                                 end
            //                                 else
            //                                     VarTemp.Kilos += ItemLedgEntry.Quantity;

            //                             until ItemLedgEntry.Next() = 0;
            //                         end;

            //                         //CÁLCULO HORAS
            //                         CapacityLedgEntry.Reset();
            //                         CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
            //                         CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                         if CapacityLedgEntry.FindSet() then begin
            //                             repeat
            //                                 VarTemp.Horas += CapacityLedgEntry.Quantity;
            //                             until CapacityLedgEntry.Next() = 0;
            //                         end;


            //                         //CÁLCULO DQO

            //                         //CÁLCULO RESIDUOS




            //                         VarTemp.Modify();
            //                     end
            //                     else begin
            //                         VarTemp.Init();
            //                         VarTemp.Item := TempOP."Source No.";
            //                         VarTemp."Descripción" := TempOP.Description;
            //                         VarTemp.Estado := Format(TempOP.Status.AsInteger());

            //                         //CÁLCULO KILOS
            //                         ItemLedgEntry.Reset();
            //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::Output);
            //                         ItemLedgEntry.SetRange("Document No.", TempOP."No.");
            //                         ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);

            //                         if ItemLedgEntry.FindSet() then begin
            //                             repeat
            //                                 If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
            //                                     UOM.Reset();
            //                                     UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                     UOM.SetRange(Code, 'KG');
            //                                     if UOM.FindFirst() then
            //                                         VarTemp.Kilos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                                 end
            //                                 else
            //                                     VarTemp.Kilos += ItemLedgEntry.Quantity;
            //                             until ItemLedgEntry.Next() = 0;
            //                         end;

            //                         //CÁLCULO HORAS
            //                         CapacityLedgEntry.Reset();
            //                         CapacityLedgEntry.SetRange("Document No.", TempOP."No.");
            //                         CapacityLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                         if CapacityLedgEntry.FindSet() then begin
            //                             repeat
            //                                 VarTemp.Horas += CapacityLedgEntry.Quantity;
            //                             until CapacityLedgEntry.Next() = 0;
            //                         end;

            //                         //CÁLCULO DQO
            //                         //CÁLCULO RESIDUOS


            //                         VarTemp.Insert();
            //                     end;
            //                 until TempOP.Next() = 0;
            //             end;


            //         end;

            //         VarTemp.Reset();
            //         if VarTemp.FindSet() then begin
            //             repeat
            //                 Rec.TransferFields(VarTemp);
            //                 Rec.Insert();


            //                 TempLotes.reset;
            //                 TempLotes.SetRange("Item No.", VarTemp.Item);
            //                 TempLotes.SetRange("Variant Code", VarTemp.Estado);
            //                 if TempLotes.FindFirst() then begin
            //                     repeat
            //                         rec.Lotes := rec.Lotes + ' ' + TempLotes."Lot No.";
            //                     until TempLotes.next = 0;

            //                 end;

            //                 //KILOS VALOR
            //                 Item.Reset();
            //                 if Item.Get(VarTemp.Item) then begin
            //                     if Valoracion = Valoracion::PMIS then begin
            //                         rec.Precio := Rec.Kilos * Item.PMIS;
            //                     end;
            //                     if Valoracion = Valoracion::PMP then begin
            //                         rec.Precio := Rec.Kilos * Item.PMP;
            //                     end;
            //                     if Valoracion = Valoracion::"Last purchase price" then begin
            //                         rec.Precio := Rec.Kilos * Item."Standard cost Moehs";
            //                     end;

            //                     //DQO
            //                     REC.DQO := REC.Kilos * Item."DQO Coefficient";

            //                 end;

            //                 //HORAS VALOR / DQO VALOR
            //                 if Valueaddedcosts.get(MonthFilt, YearFilt) then begin
            //                     rec."Horas importe" := rec.Horas * Valueaddedcosts."Hour Price";
            //                     rec."DQO importe" := Rec.DQO * Valueaddedcosts."DQO Price";
            //                 end;



            //                 //RESIDUOS
            //                 if VarTemp.Estado = '4' then begin
            //                     ItemResiduo.Reset();
            //                     ItemResiduo.SetRange("Associated product", VarTemp.Item);
            //                     if ItemResiduo.FindSet() then begin
            //                         repeat
            //                             ItemLedgEntry.Reset();
            //                             ItemLedgEntry.SetRange("Item No.", ItemResiduo."No.");
            //                             ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                             if ItemLedgEntry.FindSet() then begin
            //                                 repeat
            //                                     If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
            //                                         UOM.Reset();
            //                                         UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                         UOM.SetRange(Code, 'KG');
            //                                         if UOM.FindFirst() then
            //                                             Rec.Residuos += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                                     end
            //                                     else
            //                                         Rec.Residuos += ItemLedgEntry.Quantity;
            //                                     ItemLedgEntry.CalcFields("Cost Amount (Actual)");
            //                                     rec."Residuos importe" += ItemLedgEntry."Cost Amount (Actual)";
            //                                 until ItemLedgEntry.Next() = 0;
            //                             end;
            //                         until ItemResiduo.Next() = 0;
            //                     end;
            //                 end;




            //                 //CÁLCULO DE LOS TOTALES DE LA CABECERA
            //                 if Rec.Estado = '3' then begin
            //                     g_KilosEnCursoTotal += Rec.Kilos;
            //                     g_RealEnCursoTotal += Rec.Precio;
            //                     g_HorasEnCursoTotal += Rec.Horas;
            //                     g_HorasImporteEnCursoTotal += Rec."Horas importe";
            //                     g_DQOEnCursoTotal += Rec.DQO;
            //                     g_DQOImporteEnCursoTotal += Rec."DQO importe";
            //                     g_ResiduosEnCursoTotal += Rec.Residuos;
            //                     g_ResiduosImporteEnCursoTotal += Rec."Residuos importe";
            //                 end
            //                 else begin
            //                     g_KilosAcabadoTotal += Rec.Kilos;
            //                     g_RealAcabadoTotal += Rec.Precio;
            //                     g_HorasAcabadasTotal += Rec.Horas;
            //                     g_HorasImporteAcabadasTotal += Rec."Horas importe";
            //                     g_DQOAcabadoTotal += Rec.DQO;
            //                     g_DQOImporteAcabadoTotal += Rec."DQO importe";
            //                     g_ResiduosAcabadoTotal += Rec.Residuos;
            //                     g_ResiduosIporteAcabadoTotal += Rec."Residuos importe";
            //                 end;

            //                 // //CAMBIO DE VALORES NUMÉRICOS DE ESTADO POR VALOR ESCRITO
            //                 // if Rec.Estado = '3' then begin
            //                 //     Rec.Estado := 'EN CURSO';
            //                 // end
            //                 // else begin
            //                 //     Rec.Estado := 'ACABADA';
            //                 // end;

            //                 Rec.Modify();

            //             until VarTemp.Next() = 0;
            //         end;
            //     end;
            // }
            action("CalcularDatos")
            {
                ApplicationArea = All;
                Caption = 'Calculate';
                Image = Calculate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;


                trigger OnAction()
                var
                    cduCostesMoehs: Codeunit FuncionesCostesMOEHS;
                    recTempMesenCurso: Record "Mes en Curso OP" temporary;
                begin

                    cduCostesMoehs.MesEnCurso(recTempMesEncurso,
                                g_KilosEnCursoTotal,
                                g_KilosAcabadoTotal,
                                g_HorasEnCursoTotal,
                                g_HorasAcabadasTotal,
                                g_DQOEnCursoTotal,
                                g_DQOAcabadoTotal,
                                g_ResiduosEnCursoTotal,
                                g_ResiduosAcabadoTotal,
                                g_RealEnCursoTotal,
                                g_RealAcabadoTotal,
                                g_HorasImporteEnCursoTotal,
                                g_HorasImporteAcabadasTotal,
                                g_DQOImporteEnCursoTotal,
                                g_DQOImporteAcabadoTotal,
                                g_ResiduosImporteEnCursoTotal,
                                g_ResiduosIporteAcabadoTotal,
                                g_Empresa,
                                g_TipoValoracion,
                                g_FechaEjecucion,
                                g_Usuario,
                                g_MesFilt,
                                g_AnoFilt);
                    REC.DeleteAll();
                    recTempMesenCurso.RESET;
                    IF recTempMesenCurso.FindFirst() THEN begin
                        repeat
                            REC.TransferFields(recTempMesenCurso);
                            REC.INSERT;
                        UNTIL recTempMesenCurso.NEXT = 0;
                    END;
                END;

            }
            action("Print")
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                var
                    Text001: Label 'The report cannot be generated if there is no data';
                    ReportMesEnCursoOP: Report "Mes en Curso OP";
                begin
                    if g_Usuario <> '' then begin
                        ReportMesEnCursoOP.SetFilters(g_MesFilt, g_AnoFilt, g_TipoValoracion);
                        ReportMesEnCursoOP.Run();
                    end
                    else begin
                        Error(Text001);
                    end;
                end;
            }

            action("PrintNew")
            {
                ApplicationArea = All;
                Caption = 'Print New';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;


                trigger OnAction()
                var
                    Text001: Label 'The report cannot be generated if there is no data';
                    ReporEjecutar: Report "Mes en Curso OP";

                begin
                    if not rec.IsEmpty then begin
                        //LLAMAR A PROCEDIMIENTO DEL REPORT PARA RELLENAR REC TEMPORAL ALLÍ Y LUEGO EJECUTAR REPORT
                        ReporEjecutar.RellenarDatos(Rec, g_KilosEnCursoTotal,
                                g_KilosAcabadoTotal,
                                g_HorasEnCursoTotal,
                                g_HorasAcabadasTotal,
                                g_DQOEnCursoTotal,
                                g_DQOAcabadoTotal,
                                g_ResiduosEnCursoTotal,
                                g_ResiduosAcabadoTotal,
                                g_RealEnCursoTotal,
                                g_RealAcabadoTotal,
                                g_HorasImporteEnCursoTotal,
                                g_HorasImporteAcabadasTotal,
                                g_DQOImporteEnCursoTotal,
                                g_DQOImporteAcabadoTotal,
                                g_ResiduosImporteEnCursoTotal,
                                g_ResiduosIporteAcabadoTotal,
                                g_Empresa,
                                g_TipoValoracion,
                                g_FechaEjecucion,
                                g_Usuario,
                                g_MesFilt,
                                g_AnoFilt);
                        ReporEjecutar.RunModal();
                    end
                    else begin
                        Error(Text001);
                    end;
                end;
            }
        }
    }

    var
        g_KilosEnCursoTotal: Decimal;
        g_KilosAcabadoTotal: Decimal;
        g_HorasEnCursoTotal: Decimal;
        g_HorasAcabadasTotal: Decimal;
        g_DQOEnCursoTotal: Decimal;
        g_DQOAcabadoTotal: Decimal;
        g_ResiduosEnCursoTotal: Decimal;
        g_ResiduosAcabadoTotal: Decimal;
        g_RealEnCursoTotal: Decimal;
        g_RealAcabadoTotal: Decimal;
        g_HorasImporteEnCursoTotal: Decimal;
        g_HorasImporteAcabadasTotal: Decimal;
        g_DQOImporteEnCursoTotal: Decimal;
        g_DQOImporteAcabadoTotal: Decimal;
        g_ResiduosImporteEnCursoTotal: Decimal;
        g_ResiduosIporteAcabadoTotal: Decimal;
        g_Empresa: Text[100];
        g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];
        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;





}