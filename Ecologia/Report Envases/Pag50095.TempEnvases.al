page 50095 "Temporal Envases"
{
    Caption = 'Temporal Envases';
    PageType = List;
    SourceTable = "Temporal Envases";
    SourceTableTemporary = true;
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Tipo; Tipo)
                {
                    ApplicationArea = All;
                }
                field("Código"; "Código")
                {
                    ApplicationArea = All;
                }
                field(Nombre; Nombre)
                {
                    ApplicationArea = All;
                }
                field(Cantidad; Cantidad)
                {
                    ApplicationArea = All;
                }
                field(Peso; Peso)
                {
                    ApplicationArea = All;
                }
                field("Total peso"; "Total peso")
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
            action("Calcular")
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
                    VarTempEnv: Record "Temporal Envases" temporary;
                    VarLinPacking: Record "Lineas Pre-Packing List";
                    VarCabPacking: Record "Cab. Pre-Packing List";
                    VarPedido: Record "Sales Header";
                    TipoEnvase: Record "Tipos de Envase";
                    Filtros: Page "Filtros Temporal Envases";
                    Espana: Boolean;
                //if Filtros.RunModal() = Action::OK then begin
                begin
                    Rec.DeleteAll();
                    if Filtros.RunModal() = Action::OK then begin

                        VarLinPacking.Reset();
                        VarLinPacking.SetRange("Tipo Registro", VarLinPacking."Tipo Registro"::"Cab. Packing List");
                        if VarLinPacking.FindSet then begin
                            repeat
                                //filtros fecha
                                VarCabPacking.Reset();
                                VarCabPacking.SetRange("Nº Prepacking", VarLinPacking."Nº Prepacking");
                                if VarCabPacking.FindFirst() then begin
                                    IF (VarCabPacking."Fecha Preparación" >= Filtros.GetFechaDesde()) AND (VarCabPacking."Fecha Preparación" <= Filtros.GetFechaHasta()) then begin
                                        //filtro españa
                                        VarPedido.Reset();
                                        if VarPedido.get(VarPedido."Document Type"::Order, VarLinPacking."Nº Pedido") then begin
                                            if Filtros.GetEspana() then begin
                                                if VarPedido."Sell-to Country/Region Code" = 'ES' then begin
                                                    if VarTempEnv.Get(VarTempEnv.Tipo::Package, VarLinPacking."Cód. Env. (Pack.)") then begin
                                                        VarTempEnv.Cantidad := VarTempEnv.Cantidad + VarLinPacking."Cdad.Cód.Env. (Pack.)";
                                                        VarTempEnv."Total peso" := VarTempEnv."Total peso" + (VarTempEnv.Peso * VarLinPacking."Cdad.Cód.Env. (Pack.)");
                                                        VarTempEnv.Modify();
                                                    end
                                                    else begin
                                                        TipoEnvase.Reset();
                                                        if TipoEnvase.get(TipoEnvase.Clase::Package, VarLinPacking."Cód. Env. (Pack.)") then begin
                                                            VarTempEnv.Reset();
                                                            VarTempEnv.Init();
                                                            VarTempEnv.Tipo := VarTempEnv.Tipo::Package;
                                                            VarTempEnv."Código" := VarLinPacking."Cód. Env. (Pack.)";
                                                            VarLinPacking.CalcFields("Desc. Cód. Env. (Pack.)");
                                                            VarTempEnv.Nombre := VarLinPacking."Desc. Cód. Env. (Pack.)";
                                                            VarTempEnv.Cantidad := VarLinPacking."Cdad.Cód.Env. (Pack.)";
                                                            VarTempEnv.Peso := TipoEnvase."Tara (Kg)";
                                                            VarTempEnv."Total peso" := TipoEnvase."Tara (Kg)" * VarLinPacking."Cdad.Cód.Env. (Pack.)";
                                                            VarTempEnv.Insert();
                                                        end;

                                                    end;
                                                    if VarTempEnv.Get(VarTempEnv.Tipo::Pallet, VarLinPacking."Cód. Env. (Pallets)") then begin
                                                        VarTempEnv.Cantidad := VarTempEnv.Cantidad + VarLinPacking."Cdad.Cód.Env. (Pallet)";
                                                        VarTempEnv."Total peso" := VarTempEnv."Total peso" + (VarTempEnv.Peso * VarLinPacking."Cdad.Cód.Env. (Pallet)");
                                                        VarTempEnv.Modify();
                                                    end
                                                    else begin
                                                        TipoEnvase.Reset();
                                                        if TipoEnvase.get(TipoEnvase.Clase::Pallet, VarLinPacking."Cód. Env. (Pallets)") then begin
                                                            VarTempEnv.Reset();
                                                            VarTempEnv.Init();
                                                            VarTempEnv.Tipo := VarTempEnv.Tipo::Pallet;
                                                            VarTempEnv."Código" := VarLinPacking."Cód. Env. (Pallets)";
                                                            VarLinPacking.CalcFields("Desc. Cód. Env. (Pallets)");
                                                            VarTempEnv.Nombre := VarLinPacking."Desc. Cód. Env. (Pallets)";
                                                            VarTempEnv.Cantidad := VarLinPacking."Cdad.Cód.Env. (Pallet)";
                                                            VarTempEnv.Peso := TipoEnvase."Tara (Kg)";
                                                            VarTempEnv."Total peso" := TipoEnvase."Tara (Kg)" * VarLinPacking."Cdad.Cód.Env. (Pallet)";
                                                            VarTempEnv.Insert();
                                                        end;
                                                    end;
                                                end;
                                            end
                                            else begin
                                                if VarTempEnv.Get(VarTempEnv.Tipo::Package, VarLinPacking."Cód. Env. (Pack.)") then begin
                                                    VarTempEnv.Cantidad := VarTempEnv.Cantidad + VarLinPacking."Cdad.Cód.Env. (Pack.)";
                                                    VarTempEnv."Total peso" := VarTempEnv."Total peso" + (VarTempEnv.Peso * VarLinPacking."Cdad.Cód.Env. (Pack.)");
                                                    VarTempEnv.Modify();
                                                end
                                                else begin
                                                    TipoEnvase.Reset();
                                                    if TipoEnvase.get(TipoEnvase.Clase::Package, VarLinPacking."Cód. Env. (Pack.)") then begin
                                                        VarTempEnv.Reset();
                                                        VarTempEnv.Init();
                                                        VarTempEnv.Tipo := VarTempEnv.Tipo::Package;
                                                        VarTempEnv."Código" := VarLinPacking."Cód. Env. (Pack.)";
                                                        VarLinPacking.CalcFields("Desc. Cód. Env. (Pack.)");
                                                        VarTempEnv.Nombre := VarLinPacking."Desc. Cód. Env. (Pack.)";
                                                        VarTempEnv.Cantidad := VarLinPacking."Cdad.Cód.Env. (Pack.)";
                                                        VarTempEnv.Peso := TipoEnvase."Tara (Kg)";
                                                        VarTempEnv."Total peso" := TipoEnvase."Tara (Kg)" * VarLinPacking."Cdad.Cód.Env. (Pack.)";
                                                        VarTempEnv.Insert();
                                                    end;

                                                end;
                                                if VarTempEnv.Get(VarTempEnv.Tipo::Pallet, VarLinPacking."Cód. Env. (Pallets)") then begin
                                                    VarTempEnv.Cantidad := VarTempEnv.Cantidad + VarLinPacking."Cdad.Cód.Env. (Pallet)";
                                                    VarTempEnv."Total peso" := VarTempEnv."Total peso" + (VarTempEnv.Peso * VarLinPacking."Cdad.Cód.Env. (Pallet)");
                                                    VarTempEnv.Modify();
                                                end
                                                else begin
                                                    TipoEnvase.Reset();
                                                    if TipoEnvase.get(TipoEnvase.Clase::Pallet, VarLinPacking."Cód. Env. (Pallets)") then begin
                                                        VarTempEnv.Reset();
                                                        VarTempEnv.Init();
                                                        VarTempEnv.Tipo := VarTempEnv.Tipo::Pallet;
                                                        VarTempEnv."Código" := VarLinPacking."Cód. Env. (Pallets)";
                                                        VarLinPacking.CalcFields("Desc. Cód. Env. (Pallets)");
                                                        VarTempEnv.Nombre := VarLinPacking."Desc. Cód. Env. (Pallets)";
                                                        VarTempEnv.Cantidad := VarLinPacking."Cdad.Cód.Env. (Pallet)";
                                                        VarTempEnv.Peso := TipoEnvase."Tara (Kg)";
                                                        VarTempEnv."Total peso" := TipoEnvase."Tara (Kg)" * VarLinPacking."Cdad.Cód.Env. (Pallet)";
                                                        VarTempEnv.Insert();
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            until VarLinPacking.next = 0;
                        end;
                    end;

                    VarTempEnv.Reset();
                    if VarTempEnv.FindSet() then begin
                        repeat
                            Rec.TransferFields(VarTempEnv);
                            Rec.Insert();
                        until VarTempEnv.Next() = 0;
                    end;
                end;
            }
        }
    }

    // trigger OnOpenPage()
    // var
    //     VarTempEnv: Record "Temporal Envases" temporary;
    //     VarLinPacking: Record "Lineas Pre-Packing List";
    //     TipoEnvase: Record "Tipos de Envase";
    // begin
    //     VarLinPacking.Reset();
    //     VarLinPacking.SetRange("Tipo Registro", VarLinPacking."Tipo Registro"::"Cab. Packing List");
    //     if VarLinPacking.FindSet then begin
    //         repeat
    //             if VarTempEnv.Get(VarTempEnv.Tipo::Package, VarLinPacking."Cód. Env. (Pack.)") then begin
    //                 VarTempEnv.Cantidad := VarTempEnv.Cantidad + VarLinPacking."Cdad.Cód.Env. (Pack.)";
    //                 VarTempEnv."Total peso" := VarTempEnv."Total peso" + (VarTempEnv.Peso * VarLinPacking."Cdad.Cód.Env. (Pack.)");
    //                 VarTempEnv.Modify();
    //             end
    //             else begin
    //                 TipoEnvase.Reset();
    //                 if TipoEnvase.get(TipoEnvase.Clase::Package, VarLinPacking."Cód. Env. (Pack.)") then begin
    //                     VarTempEnv.Reset();
    //                     VarTempEnv.Init();
    //                     VarTempEnv.Tipo := VarTempEnv.Tipo::Package;
    //                     VarTempEnv."Código" := VarLinPacking."Cód. Env. (Pack.)";
    //                     VarLinPacking.CalcFields("Desc. Cód. Env. (Pack.)");
    //                     VarTempEnv.Nombre := VarLinPacking."Desc. Cód. Env. (Pack.)";
    //                     VarTempEnv.Cantidad := VarLinPacking."Cdad.Cód.Env. (Pack.)";
    //                     VarTempEnv.Peso := TipoEnvase."Tara (Kg)";
    //                     VarTempEnv."Total peso" := TipoEnvase."Tara (Kg)" * VarLinPacking."Cdad.Cód.Env. (Pack.)";
    //                     VarTempEnv.Insert();
    //                 end;

    //             end;
    //             if VarTempEnv.Get(VarTempEnv.Tipo::Pallet, VarLinPacking."Cód. Env. (Pallets)") then begin
    //                 VarTempEnv.Cantidad := VarTempEnv.Cantidad + VarLinPacking."Cdad.Cód.Env. (Pallet)";
    //                 VarTempEnv."Total peso" := VarTempEnv."Total peso" + (VarTempEnv.Peso * VarLinPacking."Cdad.Cód.Env. (Pallet)");
    //                 VarTempEnv.Modify();
    //             end
    //             else begin
    //                 TipoEnvase.Reset();
    //                 if TipoEnvase.get(TipoEnvase.Clase::Pallet, VarLinPacking."Cód. Env. (Pallets)") then begin
    //                     VarTempEnv.Reset();
    //                     VarTempEnv.Init();
    //                     VarTempEnv.Tipo := VarTempEnv.Tipo::Pallet;
    //                     VarTempEnv."Código" := VarLinPacking."Cód. Env. (Pallets)";
    //                     VarLinPacking.CalcFields("Desc. Cód. Env. (Pallets)");
    //                     VarTempEnv.Nombre := VarLinPacking."Desc. Cód. Env. (Pallets)";
    //                     VarTempEnv.Cantidad := VarLinPacking."Cdad.Cód.Env. (Pallet)";
    //                     VarTempEnv.Peso := TipoEnvase."Tara (Kg)";
    //                     VarTempEnv."Total peso" := TipoEnvase."Tara (Kg)" * VarLinPacking."Cdad.Cód.Env. (Pallet)";
    //                     VarTempEnv.Insert();
    //                 end;
    //             end;
    //         until VarLinPacking.next = 0;
    //     end;

    //     //PASAR DATOS A LA TABLA REAL

    //     VarTempEnv.Reset();
    //     if VarTempEnv.FindSet() then begin
    //         repeat
    //             Rec.TransferFields(VarTempEnv);
    //             Rec.Insert();
    //         until VarTempEnv.Next() = 0;
    //     end;
    // end;
}