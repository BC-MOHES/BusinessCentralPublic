page 50318 "Hoja coste producción acum."
{
    Caption = 'Hoja coste producción acumulada';
    SourceTable = "Resumen Producción Acumulada";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;


    layout
    {
        area(content)
        {

            group(General)
            {
                group("1")
                {
                    Caption = '';
                    field(Item; Item)
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Caption = 'Producto';
                    }
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Editable = FALSE;
                        Caption = 'Descripción';
                    }

                    field(Hoja_Cantidad; Hoja_Cantidad)
                    {
                        ApplicationArea = All;
                        Editable = FALSE;
                        Caption = 'Cantidad';
                    }

                    field(Hoja_Precio; Hoja_Precio)
                    {
                        ApplicationArea = All;
                        Editable = FALSE;
                        Caption = 'Precio';
                    }

                    field(Hoja_Periodo; Hoja_Periodo)
                    {
                        ApplicationArea = All;
                        Editable = FALSE;
                        Caption = 'Periodo';
                    }
                }

                group("RESUMEN VALOR AÑADIDO")
                {

                    fixed(DefiningFixedControl0)
                    {
                        group("Cantidad")
                        {
                            field(AddedValueQty; AddedValueQty)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cantidad';

                            }


                        }

                        group("Precio")
                        {
                            field(AddedValuePrice; AddedValuePrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Precio';

                            }
                            // field(AddedValuePriceLY; AddedValuePriceLY)
                            // {
                            //     ApplicationArea = All;
                            //     Editable = false;
                            //     Caption = 'Precio Anterior';

                            // }

                        }
                        group("Valor")
                        {
                            field(AddedValueTotal; AddedValueTotal)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Valor';

                            }
                            // field(AddedValueTotalAA; AddedValueTotalAA)
                            // {
                            //     ApplicationArea = All;
                            //     Editable = false;
                            //     Caption = 'Valor anterior';

                            // }

                        }
                    }
                }




                group("RESUMEN COMPOSICION COSTE")
                {

                    fixed(DefiningFixedControl)
                    {
                        group("Price")
                        {
                            field("Prime Cost Price"; "Prime Cost Price")
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Prime Cost';

                            }
                            field("Value Added Price"; "Value Added Price")
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Value Added';
                            }
                            field(DQO_ResPrice; DQO_ResPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'DQO+Residuos';
                            }
                            field(TasaHorariaPrice; TasaHorariaPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Tasa Horaria';
                            }

                        }

                        group("Amount")
                        {
                            field("Prime Cost Amount"; "Prime Cost Amount")
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Prime Cost';

                            }
                            field("Value AddedAmount"; "Value AddedAmount")
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Value Added';
                            }
                            field(DQO_ResAmount; DQO_ResAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'DQO+Residuos';
                            }
                            field(TasaHorariaAmount; TasaHorariaAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Tasa Horaria';
                            }
                        }
                    }
                }


                group("ANALISIS COSTE VENTAS")
                {

                    fixed(DefiningFixedControl2)
                    {
                        group("Kilos")
                        {
                            field(SalesKilos; SalesKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Sales';

                            }
                            field(HomeConsKilos; HomeConsKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Home Cons.';
                            }
                            field(ProductionKilos; ProductionKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Production';
                            }
                            field(StockIniKilos; StockIniKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Stock Inicio';
                            }
                            field(StockFinKilos; StockFinKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Stock Final';
                            }
                            field(CostKilos; CostKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cost';
                            }
                            field(CostSalesKilos; CostSalesKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cost of Sales';
                            }
                            field(AuConsAntKilos; AuConsAntKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'AuCons. A. Ant.';
                            }

                            field(AuConsActKilos; AuConsActKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'AuCons. A. Act.';
                            }

                            field(MBIKilos; MBIKilos)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = '% M.B.I.';
                            }


                        }

                        group("Price2")
                        {
                            Caption = 'Price';
                            field(SalesPrice; SalesPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Sales';

                            }
                            field(HomeConsPrice; HomeConsPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Home Cons.';
                            }

                            field(ProductionPrice; ProductionPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Production';
                            }
                            field(StockIniPrice; StockIniPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Stock Inicio';
                            }
                            field(StockFinPrice; StockFinPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Stock Final';
                            }
                            field(CostPrice; CostPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cost';
                            }
                            field(CostSalesPrice; CostSalesPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cost of Sales';
                            }
                            field(AuConsAntPrice; AuConsAntPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'AuCons. A. Ant.';
                            }

                            field(AuConsActPrice; AuConsActPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'AuCons. A. Act.';
                            }

                            field(MBIPrice; MBIPrice)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = '% M.B.I.';
                            }

                        }
                        group("Amount2")
                        {
                            Caption = 'Amount';
                            field(SalesAmount; SalesAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Sales';

                            }
                            field(HomeConsAmount; HomeConsAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Home Cons.';
                            }
                            field(ProductionAmount; ProductionAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Production';
                            }
                            field(StockIniAmount; StockIniAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Stock Inicio';
                            }
                            field(StockFinAmount; StockFinAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Stock Final';
                            }
                            field(CostAmount; CostAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cost';
                            }
                            field(CostSalesAmount; CostSalesAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'Cost of Sales';
                            }
                            field(AuConsAntAmount; AuConsAntAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'AuCons. A. Ant.';
                            }

                            field(AuConsActAmount; AuConsActAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = 'AuCons. A. Act.';
                            }

                            field(MBIAmount; MBIAmount)
                            {
                                ApplicationArea = All;
                                Editable = false;
                                Caption = '% M.B.I.';
                            }

                        }
                    }
                }


            }

            part(DetalleHojaCostes; DetalleHojaCostes)
            {
                ApplicationArea = All;
                SubPageLink = Item = FIELD(Item);
            }

            // part(HistoricosProduccion; "Históricos producción")
            // {
            //     ApplicationArea = All;
            //     SubPageLink = Item = FIELD(Item);
            // }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Print")
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Print;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text001: Label 'The report cannot be generated if there is no data';
                    ReportMesEnCursoOP: Report "Inventario Depreciacion";
                    ReportHojaCosteProduccion: Report HojaCosteProdAcum;
                    RecHojaCoste: Record "Resumen Producción Acumulada";
                begin
                    // ReportMesEnCursoOP.SetFilters(g_MesFilt, g_AnoFilt, g_TipoValoracion, g_ItemType);
                    // ReportMesEnCursoOP.Run();

                    RecHojaCoste.Reset();
                    RecHojaCoste.SetRange(Item, Rec.Item);
                    if RecHojaCoste.FindFirst() then begin
                        ReportHojaCosteProduccion.SetTableView(RecHojaCoste);
                        ReportHojaCosteProduccion.Run();
                    end;
                end;
            }
        }
    }





}