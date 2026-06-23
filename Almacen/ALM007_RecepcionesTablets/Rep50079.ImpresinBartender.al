report 50079 "Impresión Bartender"
{
    // 031 15.02.19 VCC Impresión etiquetas Bartender.

    Caption = 'Bartender Labels';
    ProcessingOnly = true;

    dataset
    {
        dataitem("Inventory Overview"; "Inventory Overview")
        {
            RequestFilterFields = "Item No.", "Lot No.";
            dataitem(EtiquetasBartender; 2000000026)
            {
                DataItemTableView = SORTING(Number)
                                    ORDER(Ascending);

                trigger OnAfterGetRecord()
                var
                    ConfFabr: Record "Manufacturing Setup";
                begin
                    Database.SelectLatestVersion();
                    IF g_txtFormato = '2' THEN
                        CurrReport.SKIP;


                    g_recImpresionEtiquetas.INIT;
                    "Inventory Overview".CalcFields("Fecha creacion lote New");
                    "Inventory Overview".CalcFields("Fecha movimiento New");
                    g_recImpresionEtiquetas."No. impresion" := contador;
                    g_recImpresionEtiquetas."No. producto" := "Inventory Overview"."Item No.";
                    "Inventory Overview".CalcFields("Fecha movimiento New");
                    g_recImpresionEtiquetas.Fecha := "Inventory Overview"."Fecha movimiento New";
                    g_recImpresionEtiquetas.Lote := "Inventory Overview"."Lot No.";
                    g_recImpresionEtiquetas.Status := "Inventory Overview"."Status New";
                    g_recImpresionEtiquetas."No. etiqueta" := FORMAT(Number);
                    IF WItem.GET("Inventory Overview"."Item No.") THEN
                        g_recImpresionEtiquetas.Descripcion := WItem.Description;
                    g_recImpresionEtiquetas."Total etiquetas" := g_intEtiquetas;
                    g_recImpresionEtiquetas.Formato := g_txtFormato;
                    g_recImpresionEtiquetas."User ID" := USERID;
                    g_recImpresionEtiquetas.Empresa := CompanyName;
                    g_recImpresionEtiquetas.Variante := "Inventory Overview"."Variant Code";
                    g_recImpresionEtiquetas."Mov Date" := "Inventory Overview"."Fecha movimiento New";
                    g_recImpresionEtiquetas.Printer := g_printer;

                    If g_txtFormato = 'ENV_ORIG_PROD' then begin
                        ConfFabr.Reset();
                        ConfFabr.Get();
                        if ConfFabr."No. Mod Etiq Particion Pallet" <> 0 then
                            g_recImpresionEtiquetas.TextEtiqueta := format(ConfFabr."No. Mod Etiq Particion Pallet");
                    end;

                    g_recImpresionEtiquetas.INSERT;
                    contador += 1;
                end;

                trigger OnPreDataItem()
                begin

                    SETRANGE(Number, 1, g_intEtiquetas);
                end;
            }

            trigger OnAfterGetRecord()
            var
                MuestraInicial: Integer;
                MuestraFinal: Integer;
                TotalMuestras: Integer;
                intBucle: Integer;
                intNoM: Integer;
                contadorMuestras: Integer;
                intPos: Integer;
                txtImpresion: Text[10];
                intPos2: Integer;
                intEtiquetas: Integer;
                intMuestras: Integer;
                intLlamada: Integer;
                intNumber: Integer;
                g_recInfoLote: Record 6505;
                IntEnvases: Integer;
                DecPeso: Decimal;
                DecPesoRest: Decimal;
                InfoLote: Record "Lot No. Information";
            begin
                Database.SelectLatestVersion();
                IF g_txtFormato = '2' THEN BEGIN

                    intNoM := 1;
                    contadorMuestras := 1;
                    intNumber := 1;
                    REPEAT
                        intPos := STRPOS(g_txtImpresion, ';');
                        IF intPos <> 0 THEN
                            txtImpresion := COPYSTR(g_txtImpresion, 1, intPos - 1)
                        ELSE
                            txtImpresion := g_txtImpresion;

                        intPos2 := STRPOS(txtImpresion, '/');
                        EVALUATE(intEtiquetas, COPYSTR(txtImpresion, 1, intPos2 - 1));
                        EVALUATE(intMuestras, COPYSTR(txtImpresion, intPos2 + 1));
                        intLlamada := 0;
                        REPEAT
                            MuestraInicial := contadorMuestras;
                            MuestraFinal := contadorMuestras + intMuestras - 1;
                            TotalMuestras := g_intEtiquetas;
                            FOR intBucle := MuestraInicial TO MuestraFinal DO BEGIN
                                g_recImpresionEtiquetas.INIT;
                                g_recImpresionEtiquetas."No. impresion" := contador;
                                g_recImpresionEtiquetas."No. producto" := "Inventory Overview"."Item No.";
                                g_recImpresionEtiquetas.Fecha := WORKDATE;
                                g_recImpresionEtiquetas.Lote := "Inventory Overview"."Lot No.";
                                g_recImpresionEtiquetas.Status := "Inventory Overview"."Status New";
                                g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intNumber);
                                IF WItem.GET("Inventory Overview"."Item No.") THEN
                                    g_recImpresionEtiquetas.Descripcion := WItem.Description;
                                g_recImpresionEtiquetas."Total etiquetas" := g_intEtiquetas;
                                g_recImpresionEtiquetas.Formato := g_txtFormato;
                                g_recImpresionEtiquetas.Empresa := CompanyName;
                                g_recImpresionEtiquetas."User ID" := USERID;
                                g_recImpresionEtiquetas.TextEtiqueta := STRSUBSTNO('%1/%2', intBucle, TotalMuestras);
                                g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intNoM);
                                g_recImpresionEtiquetas.Variante := "Inventory Overview"."Variant Code";
                                g_recImpresionEtiquetas."Mov Date" := "Inventory Overview"."Fecha movimiento New";
                                g_recImpresionEtiquetas.Printer := g_printer;
                                InfoLote.Reset();
                                if InfoLote.Get("Inventory Overview"."Item No.", "Inventory Overview"."Variant Code", "Inventory Overview"."Lot No.") then begin
                                    if InfoLote."En Homologación" then
                                        g_recImpresionEtiquetas.Homologacion := true;
                                end;
                                g_recImpresionEtiquetas.INSERT;
                                intNumber += 1;
                                contador += 1;
                            END;
                            contadorMuestras := contadorMuestras + intMuestras;
                            intLlamada += 1;
                            intNoM += 1;
                        UNTIL intLlamada = intEtiquetas;
                        g_txtImpresion := COPYSTR(g_txtImpresion, intPos + 1);
                    UNTIL intPos = 0;

                    FOR intBucle := 1 TO intNoM - 1 DO BEGIN
                        g_recImpresionEtiquetas.INIT;
                        g_recImpresionEtiquetas."No. impresion" := contador;
                        g_recImpresionEtiquetas."No. producto" := "Inventory Overview"."Item No.";
                        g_recImpresionEtiquetas.Fecha := WORKDATE;
                        g_recImpresionEtiquetas.Lote := "Inventory Overview"."Lot No.";
                        g_recImpresionEtiquetas.Status := "Inventory Overview"."Status New";
                        g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
                        IF WItem.GET("Inventory Overview"."Item No.") THEN
                            g_recImpresionEtiquetas.Descripcion := WItem.Description;
                        g_recImpresionEtiquetas."Total etiquetas" := intNoM - 1;
                        g_recImpresionEtiquetas.Formato := '5';
                        g_recImpresionEtiquetas."User ID" := USERID;
                        g_recImpresionEtiquetas.TextEtiqueta := '';
                        g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intBucle);
                        g_recImpresionEtiquetas.Variante := "Inventory Overview"."Variant Code";
                        g_recImpresionEtiquetas."Mov Date" := "Inventory Overview"."Fecha movimiento New";
                        g_recImpresionEtiquetas.Empresa := CompanyName;
                        g_recImpresionEtiquetas.Printer := g_printer;
                        g_recImpresionEtiquetas.INSERT;
                        contador += 1;
                    END;

                END;

                //XG PRUEBA
                IF g_txtFormato = '6' THEN BEGIN

                    intNoM := 1;
                    contadorMuestras := 1;
                    intNumber := 1;

                    IF g_recInfoLote.GET("Inventory Overview"."Item No.", "Inventory Overview"."Variant Code", "Inventory Overview"."Lot No.") THEN BEGIN
                        IntEnvases := g_recInfoLote."Nº Envases almacén";
                        DecPeso := g_recInfoLote."Net Weight Container";
                        DecPesoRest := g_recInfoLote."Gross Weight Container";
                    END;


                    FOR intBucle := 1 TO intNoM - 1 DO BEGIN
                        g_recImpresionEtiquetas.INIT;
                        g_recImpresionEtiquetas."No. impresion" := contador;
                        g_recImpresionEtiquetas."No. producto" := "Inventory Overview"."Item No.";
                        g_recImpresionEtiquetas.Fecha := g_recInfoLote."Entry Date";
                        g_recImpresionEtiquetas.Lote := "Inventory Overview"."Lot No.";
                        g_recImpresionEtiquetas.Status := "Inventory Overview"."Status New";
                        g_recImpresionEtiquetas."No. etiqueta" := FORMAT(intBucle);
                        IF WItem.GET("Inventory Overview"."Item No.") THEN
                            g_recImpresionEtiquetas.Descripcion := WItem.Description;
                        g_recImpresionEtiquetas."Total etiquetas" := IntEnvases;
                        g_recImpresionEtiquetas.Formato := '6';
                        g_recImpresionEtiquetas."User ID" := USERID;
                        g_recImpresionEtiquetas.TextEtiqueta := '';
                        g_recImpresionEtiquetas.TextMuestra := 'M' + FORMAT(intBucle);
                        g_recImpresionEtiquetas.Variante := "Inventory Overview"."Variant Code";
                        g_recImpresionEtiquetas.Peso := DecPeso;
                        g_recImpresionEtiquetas."Mov Date" := "Inventory Overview"."Fecha movimiento New";
                        g_recImpresionEtiquetas.Empresa := CompanyName;
                        g_recImpresionEtiquetas.Printer := g_printer;
                        g_recImpresionEtiquetas.INSERT;
                        contador += 1;
                    END;

                END;


                //XG PRUEBA
            end;

            trigger OnPreDataItem()
            var
                recConfigMuestras: Record 50033;
            begin
                Database.SelectLatestVersion();
                IF g_intEtiquetas = 0 THEN
                    ERROR(Text001);

                recConfigMuestras.RESET;
                IF recConfigMuestras.GET(g_intEtiquetas) THEN
                    g_txtImpresion := recConfigMuestras."Esquema de impresión";



                g_recImpresionEtiquetas.RESET;
                IF g_recImpresionEtiquetas.FINDLAST THEN
                    contador := g_recImpresionEtiquetas."No. impresion" + 1
                ELSE
                    contador := 1;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Nº etiquetas/muestras"; g_intEtiquetas)
                    {
                        Caption = 'Labels';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        g_intEtiquetas: Integer;
        Text001: Label 'You must report number of labels.';
        g_recImpresionEtiquetas: Record 50009;
        contador: Integer;
        WItem: Record 27;
        g_txtFormato: Text[50];
        g_txtImpresion: Text[50];
        g_fechaRegistro: Date;
        g_printer: Code[200];

    procedure SetFormato(txtPrmFormato: Text[50])
    begin
        g_txtFormato := txtPrmFormato;
    end;

    procedure SetPrinter(recPrinter: Code[200])
    begin
        g_printer := recPrinter;
    end;
    //-->INC0000178
    procedure SetFechaRegistro(RecFechaRegistro: Date)
    begin
        g_fechaRegistro := RecFechaRegistro;
    end;
    //<--INC0000178

    procedure SetImpresiones(intPrmEtiquetas: Integer)
    begin
        //-039
        g_intEtiquetas := intPrmEtiquetas;
        //+039
    end;



}

