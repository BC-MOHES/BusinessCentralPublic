page 50315 "Inventario PA"
{
    Caption = 'Inventario PA';
    SourceTable = "Temp informes OP";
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


            repeater(General)
            {
                field(Item; Item)
                {
                    Caption = 'Producto';
                    ApplicationArea = All;
                }
                field("Descripción"; Description)
                {
                    Caption = 'Descripción';
                    ApplicationArea = All;
                }

                field(Stock; Dec1)
                {
                    ApplicationArea = All;
                    Caption = 'Stock';
                }

                field(Precio; Dec2)
                {
                    Caption = 'Precio';
                    ApplicationArea = All;
                    DecimalPlaces = 0 : 4;
                }


                field(Valor; Dec3)
                {
                    ApplicationArea = All;
                    Caption = 'Importe';
                }

                field(STOCKI; Dec4)
                {
                    ApplicationArea = All;
                    Caption = 'Stock I.';
                }

                field(EntradasM; Dec5)
                {
                    ApplicationArea = All;
                    Caption = 'Entradas M.';
                }
                field(EntradasA; Dec6)
                {
                    ApplicationArea = All;
                    Caption = 'Entradas A.';
                }
                field(SALIDASM; Dec7)
                {
                    ApplicationArea = All;
                    Caption = 'Salidas M.';
                }
                field(SALIASA; Dec8)
                {
                    ApplicationArea = All;
                    Caption = 'Salidas A.';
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
            //         VarTemp: Record "Temp informes OP" temporary;
            //         FromDate: date;
            //         ToDate: date;
            //         ItemLedgEntry2: Record "Item Ledger Entry";
            //         recItem: record Item;
            //         MonthFilt: Enum "Recurrence - Month";
            //         YearFilt: Integer;
            //         ItemLedgEntry: Record "Item Ledger Entry";
            //         UOM: record "Item Unit of Measure";
            //         Filtros: Page "Fecha Retest";
            //         Valoracion: Option "PMIS","PMP","Last purchase price";
            //         ItemType: Option " ","MP","PA/PI";
            //         FromDateAño: date;
            //         ValueLedgEntry: record "Value Entry";
            //         FiltroAlmacen: text;
            //         recAlmacenes: record Location;
            //         FiltroOM: text;


            //     begin

            //         g_Usuario := UserId;
            //         g_Empresa := CompanyName;
            //         g_FechaEjecucion := WorkDate();
            //         Rec.DeleteAll();

            //         recAlmacenes.reset;
            //         recAlmacenes.SetRange(Inventariable, true);
            //         if recAlmacenes.FindFirst() then begin
            //             repeat
            //                 if FiltroAlmacen = '' then
            //                     FiltroAlmacen := recAlmacenes.Code
            //                 else
            //                     FiltroAlmacen += '|' + recAlmacenes.Code;
            //             until recAlmacenes.Next() = 0;
            //         end;

            //         FiltroOM := 'OMCAT*|OMAN*|OMCB*|OMAN*|OMCOP*|OMAN*|OMBCN*|OMMAL*|OLIMP*|OAJCON*|ONOP*|ODES*|OEC*';
            //         Filtros.SetVisibilityResumenCostesMes();
            //         filtros.SetVisibilityClasif();
            //         filtros.SetVisibilityValoracion();
            //         if Filtros.RunModal() = Action::OK then begin
            //             MonthFilt := Filtros.GetMonth();
            //             YearFilt := Filtros.GetYear();
            //             Valoracion := Filtros.GetValoracion();
            //             ItemType := Filtros.GetItemType();
            //             g_MesFilt := MonthFilt;
            //             g_AnoFilt := YearFilt;
            //             g_TipoValoracion := Valoracion;
            //             g_ItemType := ItemType;

            //             if g_ItemType = g_ItemType::" " then
            //                 error('Debe seleccionar tipo producto MP o PA/PI');

            //             FromDate := DMY2Date(1, MonthFilt.AsInteger(), YearFilt);
            //             ToDate := CalcDate('<CM>', FromDate);
            //             FromDateAño := DMY2Date(1, 1, YearFilt);
            //             if MonthFilt.AsInteger() = 0 then
            //                 Error('Hay que seleccionar el mes');

            //             recItem.reset;
            //             if g_ItemType = g_ItemType::MP then
            //                 recItem.setrange("Clasificación", recItem."Clasificación"::MP);
            //             if g_ItemType = g_ItemType::"PA/PI" then
            //                 recItem.setfilter("Clasificación", '%1|%2', recItem."Clasificación"::PA, recItem."Clasificación"::PI);
            //             recItem.setrange("No costes", false);
            //             if recItem.FindFirst() then begin
            //                 repeat
            //                     VarTemp.Init();
            //                     VarTemp.Item := recItem."No.";
            //                     VarTemp.Description := recItem.Description;
            //                     VarTemp.insert;

            //                     // ItemLedgEntry.RESET;
            //                     // ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     // ItemLedgEntry.setrange(Open, true);
            //                     // if ItemLedgEntry.FindSet() then begin
            //                     //     repeat
            //                     //         If ItemLedgEntry."Unit of Measure Code" = 'L' then begin
            //                     //             UOM.Reset();
            //                     //             UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                     //             UOM.SetRange(Code, 'KG');
            //                     //             if UOM.FindFirst() then
            //                     //                 VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity" / UOM."Qty. per Unit of Measure";
            //                     //         end else
            //                     //             VarTemp.Dec1 += ItemLedgEntry."Remaining Quantity";
            //                     //     until ItemLedgEntry.Next = 0;
            //                     // end;

            //                     //stock a fecha
            //                     recitem.Setfilter("Date Filter", '..%1', ToDate);
            //                     //filtro almacen calculado
            //                     recItem.SetFilter("Location Filter", FiltroAlmacen);
            //                     recItem.CalcFields("Net Change");
            //                     VarTemp.Dec1 := recItem."Net Change";
            //                     If recitem."Base Unit of Measure" = 'L' then begin
            //                         UOM.Reset();
            //                         UOM.SetRange("Item No.", recItem."No.");
            //                         UOM.SetRange(Code, 'KG');
            //                         if UOM.FindFirst() then
            //                             VarTemp.dec1 := VarTemp.Dec1 / UOM."Qty. per Unit of Measure";
            //                     end;


            //                     //KILOS VALOR                            

            //                     if Valoracion = Valoracion::PMIS then begin
            //                         VarTemp.Dec2 := recItem.PMIS;
            //                         VarTemp.Dec3 := VarTemp.dec1 * recItem.PMIS;
            //                     end;
            //                     if Valoracion = Valoracion::PMP then begin
            //                         VarTemp.Dec2 := recItem.PMP;
            //                         VarTemp.Dec3 := VarTemp.dec1 * recItem.PMP;
            //                     end;

            //                     if Valoracion = Valoracion::"Last purchase price" then begin
            //                         VarTemp.Dec2 := recItem."Standard cost Moehs";
            //                         VarTemp.Dec3 := VarTemp.dec1 * recItem."Standard cost Moehs";
            //                     end;

            //                     //stock inicial
            //                     recitem.Setfilter("Date Filter", '..%1', CALCDATE('-1D', "FromDateAño"));
            //                     //filtro almacen calculado
            //                     recItem.SetFilter("Location Filter", FiltroAlmacen);
            //                     recItem.CalcFields("Net Change");
            //                     VarTemp.Dec4 := recItem."Net Change";
            //                     If recitem."Base Unit of Measure" = 'L' then begin
            //                         UOM.Reset();
            //                         UOM.SetRange("Item No.", recItem."No.");
            //                         UOM.SetRange(Code, 'KG');
            //                         if UOM.FindFirst() then
            //                             VarTemp.dec4 := VarTemp.Dec4 / UOM."Qty. per Unit of Measure";
            //                     end;

            //                     //entradas mes
            //                     ItemLedgEntry.Reset();
            //                     if g_ItemType = g_ItemType::MP then
            //                         ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
            //                     if g_ItemType = g_ItemType::"PA/PI" then
            //                         //ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
            //                         ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat

            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec5 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;


            //                     ItemLedgEntry.Reset();
            //                     if g_ItemType = g_ItemType::MP then
            //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
            //                     if g_ItemType = g_ItemType::"PA/PI" then
            //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     //filtro documento
            //                     ItemLedgEntry.SetFilter("Document No.", FiltroOM);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat

            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec5 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec5 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;

            //                     //entradas año
            //                     ItemLedgEntry.Reset();
            //                     if g_ItemType = g_ItemType::MP then
            //                         ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Purchase);
            //                     if g_ItemType = g_ItemType::"PA/PI" then
            //                         //ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Output, ItemLedgEntry."Entry Type"::Consumption);
            //                         ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Output);
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat
            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec6 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;


            //                     ItemLedgEntry.Reset();
            //                     if g_ItemType = g_ItemType::MP then
            //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Positive Adjmt.");
            //                     if g_ItemType = g_ItemType::"PA/PI" then
            //                         ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     //filtro documento
            //                     ItemLedgEntry.SetFilter("Document No.", FiltroOM);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat

            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec6 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec6 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;

            //                     //salidas mes
            //                     ItemLedgEntry.Reset();
            //                     // if g_ItemType = g_ItemType::MP then
            //                     //     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
            //                     // if g_ItemType = g_ItemType::"PA/PI" then
            //                     //     ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
            //                     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat
            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec7 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;

            //                     ItemLedgEntry.Reset();
            //                     ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", FromDate, ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     //filtro documento
            //                     ItemLedgEntry.SetFilter("Document No.", FiltroOM);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat
            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec7 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec7 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;

            //                     //salidas año
            //                     ItemLedgEntry.Reset();
            //                     // if g_ItemType = g_ItemType::MP then
            //                     //     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
            //                     // if g_ItemType = g_ItemType::"PA/PI" then
            //                     //     ItemLedgEntry.Setrange("Entry Type", ItemLedgEntry."Entry Type"::Sale);
            //                     ItemLedgEntry.Setfilter("Entry Type", '%1|%2', ItemLedgEntry."Entry Type"::Consumption, ItemLedgEntry."Entry Type"::Sale);
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat
            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec8 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;

            //                     ItemLedgEntry.Reset();
            //                     ItemLedgEntry.SetRange("Entry Type", ItemLedgEntry."Entry Type"::"Negative Adjmt.");
            //                     ItemLedgEntry.SetRange("Item No.", recItem."No.");
            //                     ItemLedgEntry.SetRange("Posting Date", "FromDateAño", ToDate);
            //                     //filtro almacen
            //                     ItemLedgEntry.SetFilter("Location Code", FiltroAlmacen);
            //                     //filtro documento
            //                     ItemLedgEntry.SetFilter("Document No.", FiltroOM);
            //                     if ItemLedgEntry.FindSet() then begin
            //                         repeat
            //                             If recitem."Base Unit of Measure" = 'L' then begin
            //                                 UOM.Reset();
            //                                 UOM.SetRange("Item No.", ItemLedgEntry."Item No.");
            //                                 UOM.SetRange(Code, 'KG');
            //                                 if UOM.FindFirst() then
            //                                     VarTemp.dec8 += ItemLedgEntry.Quantity / UOM."Qty. per Unit of Measure";
            //                             end
            //                             else
            //                                 VarTemp.dec8 += ItemLedgEntry.Quantity;

            //                         until ItemLedgEntry.Next() = 0;
            //                     end;

            //                     VarTemp.modify;

            //                 until recItem.next = 0;
            //             end;

            //             VarTemp.Reset();
            //             if VarTemp.FindSet() then begin
            //                 repeat
            //                     Rec.TransferFields(VarTemp);
            //                     Rec.Insert();
            //                     rec.dec7 := abs(rec.dec7);
            //                     rec.dec8 := abs(rec.dec8);
            //                     Rec.Modify();
            //                 until VarTemp.Next() = 0;
            //             end;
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
                    recTempInvetarioPA: Record "Temp informes OP" temporary;
                begin

                    cduCostesMoehs.InventarioPA(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);
                    REC.DeleteAll();
                    recTempInvetarioPA.RESET;
                    IF recTempInvetarioPA.FindFirst() THEN begin
                        repeat
                            REC.TransferFields(recTempInvetarioPA);
                            REC.INSERT;
                        UNTIL recTempInvetarioPA.NEXT = 0;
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
                    ReportMesEnCursoOP: Report "Inventario Productos";
                begin
                    if g_Usuario <> '' then begin
                        ReportMesEnCursoOP.SetFilters(g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);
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
                    RepInventario: Report "Inventario Productos New";

                begin
                    if not rec.IsEmpty then begin
                        //LLAMAR A PROCEDIMIENTO DEL REPORT PARA RELLENAR REC TEMPORAL ALLÍ Y LUEGO EJECUTAR REPORT
                        RepInventario.RellenarDatos(Rec, g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);
                        RepInventario.RunModal();
                    end
                    else begin
                        Error(Text001);
                    end;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        TempDepreciation: record 50117;
    begin
        TempDepreciation.reset;
        TempDepreciation.deleteall;
    end;

    var
        // g_KilosEnCursoTotal: Decimal;
        // g_KilosAcabadoTotal: Decimal;
        // g_HorasEnCursoTotal: Decimal;
        // g_HorasAcabadasTotal: Decimal;
        // g_DQOEnCursoTotal: Decimal;
        // g_DQOAcabadoTotal: Decimal;
        // g_ResiduosEnCursoTotal: Decimal;
        // g_ResiduosAcabadoTotal: Decimal;
        // g_RealEnCursoTotal: Decimal;
        // g_RealAcabadoTotal: Decimal;
        // g_HorasImporteEnCursoTotal: Decimal;
        // g_HorasImporteAcabadasTotal: Decimal;
        // g_DQOImporteEnCursoTotal: Decimal;
        // g_DQOImporteAcabadoTotal: Decimal;
        // g_ResiduosImporteEnCursoTotal: Decimal;
        // g_ResiduosIporteAcabadoTotal: Decimal;

        g_Empresa: Text[100];
        g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
        g_ItemType: Option " ","MP","PA/PI";
        g_FechaEjecucion: Date;
        g_Usuario: Code[50];

        g_MesFilt: Enum "Recurrence - Month";
        g_AnoFilt: Integer;





}