report 50111 "Etiquetas OVERPACK varios"
{
    // 150 27.10.20 VCC: Etiquetas logística
    // 317 09.09.21 VCC: Etiquetas OVERACK mayor de 26  asignar doble letra AA,AB... BA,BB,...
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Logistica/LOG028_EtiquetasOverpack/EtiquetasOVERPACKVarios.rdl';


    dataset
    {
        dataitem("Sales Line"; 37)
        {
            dataitem(LineasPakingList; 2000000026)
            {
                DataItemTableView = SORTING(Number);
                dataitem(Etiqueta; 2000000026)
                {
                    DataItemTableView = SORTING(Number);
                    column(LetraEtiqueta; LetraEtiqueta)
                    {
                    }
                    column(PesoNeto; PesoNeto)
                    {
                    }
                    column(Producto; Producto)
                    {
                    }
                    column(Empresa; CompanyInformation.Name)
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        Letra1: Text;
                        Letra2: Text;
                    begin
                        //-317
                        IF ContadorEtiqueta < 27 THEN BEGIN
                            //+317
                            LetraEtiqueta := GetLetra(ContadorEtiqueta);
                            //-317
                        END ELSE BEGIN
                            //letra 1
                            IF (ContadorEtiqueta MOD 26) <> 0 THEN
                                Letra1 := GetLetra(ContadorEtiqueta DIV 26)
                            ELSE
                                Letra1 := GetLetra((ContadorEtiqueta DIV 26) - 1);

                            //letra 2

                            IF (ContadorEtiqueta MOD 26) = 0 THEN
                                Letra2 := 'Z'
                            ELSE
                                Letra2 := GetLetra(ContadorEtiqueta MOD 26);

                            LetraEtiqueta := Letra1 + Letra2;
                        END;
                        //+317
                        ContadorEtiqueta += 1;
                    end;

                    trigger OnPreDataItem()
                    begin
                        SETRANGE(Number, 1, LineasPrePackingList."Cdad.Cód.Env. (Pallet)")
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    LineasPrePackingListCero: Record "Lineas Pre-Packing List";
                    intSiguiente: Integer;
                begin

                    IF Number = 1 THEN
                        LineasPrePackingList.FINDFIRST
                    ELSE
                        LineasPrePackingList.NEXT;

                    PesoNeto := LineasPrePackingList."Total Peso Neto" / LineasPrePackingList."Cdad.Cód.Env. (Pallet)";


                    //buscar siguiente disntinta de 0
                    LineasPrePackingListCero.RESET;
                    LineasPrePackingListCero.SETRANGE("Tipo Registro", LineasPrePackingList."Tipo Registro");
                    LineasPrePackingListCero.SETRANGE("Nº Prepacking", LineasPrePackingList."Nº Prepacking");
                    LineasPrePackingListCero.SETFILTER("Cdad.Cód.Env. (Pallet)", '<>%1', 0);
                    LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '>%1', LineasPrePackingList."Nº Linea Prepacking");
                    IF LineasPrePackingListCero.FINDFIRST THEN
                        intSiguiente := LineasPrePackingListCero."Nº Linea Prepacking"
                    ELSE
                        intSiguiente := 0;
                    //buscar 0
                    LineasPrePackingListCero.RESET;
                    LineasPrePackingListCero.SETRANGE(LineasPrePackingListCero."Tipo Registro", LineasPrePackingList."Tipo Registro");
                    LineasPrePackingListCero.SETRANGE("Nº Prepacking", LineasPrePackingList."Nº Prepacking");
                    LineasPrePackingListCero.SETRANGE("Cdad.Cód.Env. (Pallet)", 0);
                    //LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking",'>%1',LineasPrePackingList."Nº Linea Prepacking");
                    IF intSiguiente = 0 THEN
                        LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '>%1', LineasPrePackingList."Nº Linea Prepacking")
                    ELSE
                        LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking", '%1..%2', LineasPrePackingList."Nº Linea Prepacking", intSiguiente);
                    //LineasPrePackingListCero.SETFILTER("Nº Linea Prepacking",'%1..%2',LineasPrePackingList."Nº Linea Prepacking"+1,LineasPrePackingList."Nº Linea Prepacking"+10000);
                    IF LineasPrePackingListCero.FINDSET THEN BEGIN
                        REPEAT
                            PesoNeto += LineasPrePackingListCero."Total Peso Neto";
                        UNTIL LineasPrePackingListCero.NEXT = 0;
                    END;

                end;

                trigger OnPreDataItem()
                begin

                    LineasPrePackingList.RESET;
                    LineasPrePackingList.SETRANGE("Documento origen", LineasPrePackingList."Documento origen"::"Sales Order");
                    LineasPrePackingList.SETRANGE("Nº Pedido", SalesHeader."No.");
                    //-vc
                    LineasPrePackingList.SETFILTER("Cdad.Cód.Env. (Pallet)", '<>%1', 0);
                    //+vc
                    SETRANGE(Number, 1, LineasPrePackingList.COUNT);
                    //g_intContador := LineasPrePackingList.COUNT;

                end;
            }

            trigger OnAfterGetRecord()
            var
                Item: Record 27;
            begin
                SalesHeader.GET("Document Type", "Document No.");
                PesoNeto := 0;
                Producto := '';


                Item.GET("Sales Line"."No.");
                Producto := COPYSTR(Item."ADR Description", 1, 7);
                ContadorEtiqueta := 1;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompanyInformation.GET;
    end;

    var
        PesoNeto: Decimal;
        CompanyInformation: Record 79;
        Producto: Code[20];
        CabeceraPrePackingList: Record "Cab. Pre-Packing List";
        LineasPrePackingList: Record "Lineas Pre-Packing List";
        EsPacking: Boolean;
        SalesHeader: Record 36;
        ContadorEtiqueta: Integer;
        LetraEtiqueta: Text;
        g_intContador: Integer;

    local procedure GetLetra(intPrmNumero: Integer): Text
    begin
        IF intPrmNumero = 1 THEN
            EXIT('A');
        IF intPrmNumero = 2 THEN
            EXIT('B');
        IF intPrmNumero = 3 THEN
            EXIT('C');
        IF intPrmNumero = 4 THEN
            EXIT('D');
        IF intPrmNumero = 5 THEN
            EXIT('E');
        IF intPrmNumero = 6 THEN
            EXIT('F');
        IF intPrmNumero = 7 THEN
            EXIT('G');
        IF intPrmNumero = 8 THEN
            EXIT('H');
        IF intPrmNumero = 9 THEN
            EXIT('I');
        IF intPrmNumero = 10 THEN
            EXIT('J');
        IF intPrmNumero = 11 THEN
            EXIT('K');
        IF intPrmNumero = 12 THEN
            EXIT('L');
        IF intPrmNumero = 13 THEN
            EXIT('M');
        IF intPrmNumero = 14 THEN
            EXIT('N');
        IF intPrmNumero = 15 THEN
            EXIT('O');
        IF intPrmNumero = 16 THEN
            EXIT('P');
        IF intPrmNumero = 17 THEN
            EXIT('Q');
        IF intPrmNumero = 18 THEN
            EXIT('R');
        IF intPrmNumero = 19 THEN
            EXIT('S');
        IF intPrmNumero = 20 THEN
            EXIT('T');
        IF intPrmNumero = 21 THEN
            EXIT('U');
        IF intPrmNumero = 22 THEN
            EXIT('V');
        IF intPrmNumero = 23 THEN
            EXIT('W');
        IF intPrmNumero = 24 THEN
            EXIT('X');
        IF intPrmNumero = 25 THEN
            EXIT('Y');
        IF intPrmNumero = 26 THEN
            EXIT('Z');
    end;
}

