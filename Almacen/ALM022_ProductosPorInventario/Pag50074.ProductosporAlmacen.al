page 50074 "Productos por Almacen"
{
    Caption = 'Products by Warehouse';
    PageType = List;
    SourceTable = "Temporal Productos por Almacen";
    SourceTableTemporary = true;
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Inventario; Inventario)
                {
                    ApplicationArea = All;
                }
                field("Base Unit of Measure"; "Base Unit of Measure")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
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
                    VarTempEnv: Record "Temporal Productos por Almacen" temporary;
                    VarInventario: Record "Inventory Overview";
                    VarItem: Record Item;
                    Filtros: Page "Filtro Almacén";
                    VarAlmacen: Code[10];
                    Qty: Decimal;
                begin
                    Rec.DeleteAll();
                    if Filtros.RunModal() = Action::OK then begin
                        VarAlmacen := Filtros.GetAlmacen();
                        if VarItem.FindSet() then begin
                            repeat
                                Qty := 0;
                                VarTempEnv.Init();
                                VarTempEnv."No." := VarItem."No.";
                                VarTempEnv.Description := VarItem.Description;
                                VarTempEnv."Base Unit of Measure" := VarItem."Base Unit of Measure";
                                VarTempEnv."Location Code" := VarAlmacen;
                                VarTempEnv."Lead Time Calculation" := VarItem."Lead Time Calculation";
                                VarInventario.Reset();
                                VarInventario.SetRange("Item No.", VarItem."No.");
                                VarInventario.SetRange("Location Code", VarAlmacen);
                                if VarInventario.FindSet() then begin
                                    repeat
                                        // VarInventario.CalcFields(Quantity);
                                        // Qty := Qty + VarInventario.Quantity;
                                        VarInventario.CalcFields(ItemQuantity);
                                        Qty := Qty + VarInventario.ItemQuantity;
                                    until VarInventario.Next() = 0;
                                end;
                                VarTempEnv.Inventario := Qty;
                                VarTempEnv.Insert();
                            until VarItem.Next() = 0;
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
}