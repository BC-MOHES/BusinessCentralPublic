page 50097 "Temporal Compras"
{
    Caption = 'Temporal Compras';
    PageType = List;
    SourceTable = 32;
    SourceTableTemporary = true;
    UsageCategory = Lists;


    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field("Source No."; "Source No.")
                {
                    Caption = 'Source No.';
                    ApplicationArea = All;
                }
                field("Item Description"; "Item Description")
                {
                    Caption = 'Vendor Name';
                    ApplicationArea = All;
                }
                field("Manufacturer Code"; "Manufacturer Code")
                {
                    Caption = 'Manufacturer Code';
                    ApplicationArea = All;
                }
                field("Package No."; "Package No.")
                {
                    Caption = 'Manufacturer Name';
                    ApplicationArea = All;
                    CaptionClass = '3, Nombre Fabricante';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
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
                    Filtros: Page "Filtros Temporal Compras";
                    MovProd: Record 32;
                    MovProdTemp: Record 32 temporary;
                    VarAlb: Record 120;
                    VarPed: Record "Purchase Header";
                    VarLinPed: Record "Purchase Line";
                    Contador: Integer;
                    VarItem: Record Item;
                    VarProv: Record Vendor;
                    VarManuf: Record 50004;
                begin
                    Rec.DeleteAll();
                    Contador := 0;
                    if Filtros.RunModal() = Action::OK then begin
                        MovProd.Reset();
                        MovProd.SetRange("Entry Type", MovProd."Entry Type"::Purchase);
                        if MovProd.FindSet() then begin
                            repeat
                                if (MovProd."Document Date" >= Filtros.GetFechaDesde()) AND (MovProd."Document Date" <= Filtros.GetFechaHasta()) then begin
                                    if Filtros.Getextranjero() then begin
                                        if MovProd."Country/Region Code" <> 'ES' then begin
                                            MovProdTemp.setrange("Item No.", MovProd."Item No.");
                                            MovProdTemp.SetRange("Variant Code", MovProd."Variant Code");
                                            if MovProdTemp.FindFirst() then begin
                                                MovProdTemp.Quantity += MovProd.Quantity;
                                                MovProdTemp.Modify();
                                            end
                                            else begin
                                                MovProdTemp.Reset();
                                                if MovProdTemp.FindLast() then
                                                    Contador += 1
                                                else
                                                    Contador := 1;
                                                MovProdTemp.Reset();
                                                MovProdTemp.Init();
                                                MovProdTemp."Entry No." := Contador;
                                                MovProdTemp."Item No." := MovProd."Item No.";
                                                VarItem.Reset();
                                                if VarItem.get(MovProd."Item No.") then
                                                    MovProdTemp.Description := VarItem.Description;
                                                MovProdTemp."Variant Code" := MovProd."Variant Code";
                                                MovProdTemp."Source No." := MovProd."Source No.";
                                                VarProv.Reset();
                                                if VarProv.get(MovProd."Source No.") then
                                                    MovProdTemp."Item Description" := VarProv.Name;
                                                MovProdTemp."Manufacturer Code" := MovProd."Manufacturer Code";
                                                MovProdTemp.Quantity := MovProd.Quantity;
                                                if VarManuf.get(MovProd."Manufacturer Code") then
                                                    MovProdTemp."Package No." := VarManuf.Name;
                                                MovProdTemp."Unit of Measure Code" := MovProd."Unit of Measure Code";
                                                MovProdTemp.Insert();
                                            end;
                                        end;
                                    end
                                    else begin
                                        MovProdTemp.setrange("Item No.", MovProd."Item No.");
                                        MovProdTemp.SetRange("Variant Code", MovProd."Variant Code");
                                        if MovProdTemp.FindFirst() then begin
                                            MovProdTemp.Quantity += MovProd.Quantity;
                                            MovProdTemp.Modify();
                                        end
                                        else begin
                                            MovProdTemp.Reset();
                                            if MovProdTemp.FindLast() then
                                                Contador += 1
                                            else
                                                Contador := 1;
                                            MovProdTemp.Reset();
                                            MovProdTemp.Init();
                                            MovProdTemp."Entry No." := Contador;
                                            MovProdTemp."Item No." := MovProd."Item No.";
                                            VarItem.Reset();
                                            if VarItem.get(MovProd."Item No.") then
                                                MovProdTemp.Description := VarItem.Description;
                                            MovProdTemp."Variant Code" := MovProd."Variant Code";
                                            MovProdTemp."Source No." := MovProd."Source No.";
                                            VarProv.Reset();
                                            if VarProv.get(MovProd."Source No.") then
                                                MovProdTemp."Item Description" := VarProv.Name;//PROBLEMA DE LONGITUD
                                            MovProdTemp."Manufacturer Code" := MovProd."Manufacturer Code";
                                            MovProdTemp.Quantity := MovProd.Quantity;
                                            if VarManuf.get(MovProd."Manufacturer Code") then
                                                MovProdTemp."Package No." := VarManuf.Name;
                                            MovProdTemp."Unit of Measure Code" := MovProd."Unit of Measure Code";
                                            MovProdTemp.Insert();
                                        end;
                                    end;
                                end;
                            until MovProd.Next() = 0;
                        end;
                    end;
                    MovProdTemp.Reset();
                    if MovProdTemp.FindSet() then begin
                        repeat
                            Rec.TransferFields(MovProdTemp);
                            Rec.Insert();
                        until MovProdTemp.Next() = 0;
                    end;
                end;
            }
        }
    }

    var
        CodProv: Code[20];
        CodManuf: Code[20];
        "Vendor Name": Code[20];
        "Manuf Name": Code[20];
}