report 50174 "Actualizar Ofertas"
{
    // 07.02.23 vcatalan: Proceso cambio de NIF'S.

    Caption = 'Actualizar Ofertas';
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
        CabOferta: Record "Sales Header";
        LinOferta: Record "Sales Line";
    begin
        CabOferta.Reset();
        CabOferta.SetRange("Document Type", CabOferta."Document Type"::Quote);
        if CabOferta.FindSet() then begin
            repeat
                LinOferta.Reset();
                LinOferta.SetRange("Document No.", CabOferta."No.");
                if LinOferta.FindSet() then begin
                    repeat
                        LinOferta."Tipo Oferta" := CabOferta."Tipo Oferta";
                        LinOferta.Modify();
                    until LinOferta.Next() = 0;
                end
            until CabOferta.Next() = 0;
        end;


    end;
}