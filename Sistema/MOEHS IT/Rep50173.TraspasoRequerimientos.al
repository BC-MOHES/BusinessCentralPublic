report 50173 "Traspaso Requerimientos"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Traspaso Requerimientos';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {


    }

    labels
    {
    }

    trigger OnPostReport()
    begin

        MESSAGE('Proceso finalizado');
    end;

    trigger OnPreReport()
    begin
        ImportarDatos;
    end;


    local procedure ImportarDatos()
    var

        PedVenta: Record "Sales Header";
        ReqFactbox: Record "Editar factbox requerimientos";
        Contador: Integer;
    begin
        //TRASPASAR DE LOS PEDIDOS A LAS TABLA 50023
        PedVenta.Reset();
        if PedVenta.FindSet() then begin
            repeat
                Contador := 0;
                if PedVenta."Document Type" = PedVenta."Document Type"::Order then begin
                    if not ReqFactbox.get(ReqFactbox."Document Type"::Order, PedVenta."No.") then begin
                        ReqFactbox.Reset();
                        ReqFactbox.Init();
                        ReqFactbox."Document Type" := ReqFactbox."Document Type"::Order;
                        ReqFactbox."No." := PedVenta."No.";
                        if PedVenta."Location Request" <> '' then begin
                            ReqFactbox."Warehouse Req New" := PedVenta."Location Request";
                            Contador := Contador + 1;
                        end;
                        if PedVenta."Logistic Request" <> '' then begin
                            ReqFactbox."Logistics Req New" := PedVenta."Logistic Request";
                            Contador := Contador + 1;
                        end;
                        if PedVenta."Laboratoy Request" <> '' then begin
                            ReqFactbox."QC Req New" := Pedventa."Laboratoy Request";
                            Contador := Contador + 1;
                        end;
                        if Contador > 0 then
                            ReqFactbox.Insert();
                    end;
                end
                else begin
                    if not ReqFactbox.get(ReqFactbox."Document Type"::Quote, PedVenta."No.") then begin
                        ReqFactbox.Reset();
                        ReqFactbox.Init();
                        ReqFactbox."Document Type" := ReqFactbox."Document Type"::Quote;
                        ReqFactbox."No." := PedVenta."No.";
                        if PedVenta."Location Request" <> '' then begin
                            ReqFactbox."Warehouse Req New" := PedVenta."Location Request";
                            Contador := Contador + 1;
                        end;
                        if PedVenta."Logistic Request" <> '' then begin
                            ReqFactbox."Logistics Req New" := PedVenta."Logistic Request";
                            Contador := Contador + 1;
                        end;
                        if PedVenta."Laboratoy Request" <> '' then begin
                            ReqFactbox."QC Req New" := Pedventa."Laboratoy Request";
                            Contador := Contador + 1;
                        end;
                        if Contador > 0 then
                            ReqFactbox.Insert();
                    end;
                end;

            until PedVenta.Next() = 0;
        end;


    end;
}