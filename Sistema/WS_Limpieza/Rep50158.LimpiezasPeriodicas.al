report 50158 "Limpiezas Periodicas"
{
    // [01] P0021: 08/05/18:CCES:ASB:# Interface QM - StarLims
    //   <NEW> nuevo report de proceso INT022
    // [02] XGG 050219
    //   Se añaden las variantes de producto a las tablas 50020,50021,50022 y Report 50050
    // 259 24.02.21 VCC: Actualizar campo Actualizando de Inventory Overview cuando se pasa a disponible.

    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000; 2000000026)
        {
            DataItemTableView = SORTING(Number)
                                WHERE(Number = CONST(1));

            trigger OnAfterGetRecord()
            var
                InfoLote: Record "Lot No. Information";
                RegistroMovimientoCalidadRec: record "Registro Movimientos Calidad";
                EstadoInicial: Code[20];
                recStatus: Record "Lot-/ Serial No. Status";

                EmailMessage: Codeunit "Email Message";
                Email: Codeunit Email;
                PurchaseProposalLines: record "Purchase Proposal Lines";
                URLText: text;
                RecordURL: record Incidencias;
                Recipients: List of [Text];
                Body: Text;
                ManufSetup: Record "Manufacturing Setup";
                UserSetup2: Record "User Setup";

                ItemLedgerEntry: Record "Item Ledger Entry";
                Qty: Decimal;
                NRegistro: Integer;

                Salas: Record Salas;

                FechaResultadoSuelo: Date;
                ExpresionSuelo: Text;
                CheckSuelo: Boolean;

                FechaResultadoSuperficiesHorizontales: Date;
                ExpresionSuperficiesHorizontales: Text;
                CheckSuperficiesHorizontales: Boolean;

                FechaResultadoTuboExtraccion: Date;
                ExpresionTuboExtraccion: Text;
                CheckTuboExtraccion: Boolean;

                FechaResultadoFiltroExtraccion: Date;
                ExpresionFiltroExtraccion: Text;
                CheckFiltroExtraccion: Boolean;

                FechaResultadoParedesyTechos: Date;
                ExpresionParedesyTechos: Text;
                CheckParedesyTechos: Boolean;

                FechaResultadoCristales: Date;
                ExpresionCristales: Text;
                CheckCristales: Boolean;

                FechaResultadoZonaPesajes: Date;
                ExpresionZonaPesajes: Text;
                CheckZonaPesajes: Boolean;

                FechaResultadoMesaUtensilios: Date;
                ExpresionMesaUtensilios: Text;
                CheckMesaUtensilios: Boolean;

                CheckTotal: Boolean;
                RegistroLimpieza: Record "Registro limpieza";

                Recipients1: List of [Text];
                Recipients2: List of [Text];

                Lines: Text;
                Footer: Text;

                RecRegistroLimpieza: Record "Registro limpieza";
                NRegistroLimpieza: Integer;
            begin
                //RECORRER TODAS LAS SALAS
                Salas.Reset();
                if Salas.FindSet() then begin
                    repeat
                        if Salas.Estado = Salas.Estado::Available then begin
                            //REVISAR CADA UNO DE LOS CHECKS POR SI HA PASADO EL PERIODO Y NECESITA HACER UNA LIMPIEZA
                            CheckTotal := false;
                            CheckSuelo := false;
                            CheckSuperficiesHorizontales := false;
                            CheckTuboExtraccion := false;
                            CheckFiltroExtraccion := false;
                            CheckParedesyTechos := false;
                            CheckCristales := false;
                            CheckZonaPesajes := false;
                            CheckMesaUtensilios := false;
                            //SUELO
                            if Salas."Frec Suelo" <> 0 then begin
                                ExpresionSuelo := '<+' + format(Salas."Frec Suelo") + 'D>';
                                FechaResultadoSuelo := CalcDate(ExpresionSuelo, Salas."Ult Fecha Suelo");
                                if FechaResultadoSuelo <= Today then begin
                                    //MARCAR CHECK
                                    CheckSuelo := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //SUPERFICIES HORIZONTALES
                            if Salas."Frec Superficies Horizontales" <> 0 then begin
                                ExpresionSuperficiesHorizontales := '<+' + format(Salas."Frec Superficies Horizontales") + 'D>';
                                FechaResultadoSuperficiesHorizontales := CalcDate(ExpresionSuperficiesHorizontales, Salas."Ult Fecha Superficies Horiz");
                                if FechaResultadoSuperficiesHorizontales <= Today then begin
                                    //MARCAR CHECK
                                    CheckSuperficiesHorizontales := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //TUBO EXTRACCION
                            if Salas."Frec Tubo Extraccion" <> 0 then begin
                                ExpresionTuboExtraccion := '<+' + format(Salas."Frec Tubo Extraccion") + 'D>';
                                FechaResultadoTuboExtraccion := CalcDate(ExpresionTuboExtraccion, Salas."Ult Fecha Tubo Extraccion");
                                if FechaResultadoTuboExtraccion <= Today then begin
                                    //MARCAR CHECK
                                    CheckTuboExtraccion := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //FILTRO EXTRACCION - NO EXISTE
                            // if Salas."Frec Filtro Extraccion" <> 0 then begin
                            //     ExpresionFiltroExtraccion := '<+' + format(Salas."Frec Filtro Extraccion") + 'D>';
                            //     FechaResultadoFiltroExtraccion := CalcDate(ExpresionFiltroExtraccion, Salas."Ult Fecha Filtro Extraccion");
                            //     if FechaResultadoFiltroExtraccion <= Today then begin
                            //         //MARCAR CHECK
                            //         CheckFiltroExtraccion := true;
                            //         CheckTotal := true;
                            //     end;
                            // end;

                            //PAREDES Y TECHOS
                            if Salas."Frec Parades y Techos" <> 0 then begin
                                ExpresionParedesyTechos := '<+' + format(Salas."Frec Parades y Techos") + 'D>';
                                FechaResultadoParedesyTechos := CalcDate(ExpresionParedesyTechos, Salas."Ult Fecha Parades y Techos");
                                if FechaResultadoParedesyTechos <= Today then begin
                                    //MARCAR CHECK
                                    CheckParedesyTechos := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //CRISTALES
                            if Salas."Frec Cristales" <> 0 then begin
                                ExpresionCristales := '<+' + format(Salas."Frec Cristales") + 'D>';
                                FechaResultadoCristales := CalcDate(ExpresionCristales, Salas."Ult Fecha Cristales");
                                if FechaResultadoCristales <= Today then begin
                                    //MARCAR CHECK
                                    CheckCristales := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //ZONA PESAJES
                            if Salas."Frec Zona Pesajes" <> 0 then begin
                                ExpresionZonaPesajes := '<+' + format(Salas."Frec Zona Pesajes") + 'D>';
                                FechaResultadoZonaPesajes := CalcDate(ExpresionZonaPesajes, Salas."Ult Fecha Zona Pesajes");
                                if FechaResultadoZonaPesajes <= Today then begin
                                    //MARCAR CHECK
                                    CheckZonaPesajes := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //MESA DE UTENSILIOS
                            if Salas."Frec Mesa de Utensilios" <> 0 then begin
                                ExpresionMesaUtensilios := '<+' + format(Salas."Frec Mesa de Utensilios") + 'D>';
                                FechaResultadoMesaUtensilios := CalcDate(ExpresionMesaUtensilios, Salas."Ult Fecha Mesa de Utensilios");
                                if FechaResultadoMesaUtensilios <= Today then begin
                                    //MARCAR CHECK
                                    CheckMesaUtensilios := true;
                                    CheckTotal := true;
                                end;
                            end;

                            //CREAR REGISTRO DE LIMPIEZA EN EL CASO QUE SEA NECESARIO CON LOS CHECKS MARCADOS
                            if CheckTotal then begin
                                IF RecRegistroLimpieza.FINDLAST THEN
                                    NRegistroLimpieza := RecRegistroLimpieza.NMov + 1;
                                RegistroLimpieza.Init();
                                RegistroLimpieza.NMov := NRegistroLimpieza;
                                RegistroLimpieza.Fecha := Today;
                                RegistroLimpieza.Hora := Time;
                                RegistroLimpieza.Empresa := CompanyName;
                                RegistroLimpieza.Observaciones := 'Limpieza periódica';
                                RegistroLimpieza.Validate("RFID User", '000');


                                //MARCAR CHECKS Y CAMBIAR ULTIMA FECHA
                                if CheckSuelo then begin
                                    RegistroLimpieza."Suelo New" := RegistroLimpieza."Suelo New"::SI;
                                    Salas."Ult Fecha Suelo" := Today;
                                end;
                                if CheckSuperficiesHorizontales then begin
                                    RegistroLimpieza."Superficies Horizontales New" := RegistroLimpieza."Superficies Horizontales New"::SI;
                                    Salas."Ult Fecha Superficies Horiz" := Today;
                                end;
                                if CheckTuboExtraccion then begin
                                    RegistroLimpieza."Tubo Extracción New" := RegistroLimpieza."Tubo Extracción New"::SI;
                                    Salas."Ult Fecha Tubo Extraccion" := Today;
                                end;
                                if CheckFiltroExtraccion then begin
                                    RegistroLimpieza."Filtro Extracción New" := RegistroLimpieza."Filtro Extracción New"::SI;
                                    Salas."Ult Fecha Filtro Extraccion" := Today;
                                end;
                                if CheckParedesyTechos then begin
                                    RegistroLimpieza."Paredes y Techos New" := RegistroLimpieza."Paredes y Techos New"::SI;
                                    Salas."Ult Fecha Parades y Techos" := Today;
                                end;
                                if CheckCristales then begin
                                    RegistroLimpieza."Cristales New" := RegistroLimpieza."Cristales New"::SI;
                                    Salas."Ult Fecha Cristales" := Today;
                                end;
                                if CheckZonaPesajes then begin
                                    RegistroLimpieza."Zona pesajes New" := RegistroLimpieza."Zona pesajes New"::SI;
                                    Salas."Ult Fecha Zona Pesajes" := Today;
                                end;
                                if CheckMesaUtensilios then begin
                                    RegistroLimpieza."Mesa de utensilios New" := RegistroLimpieza."Mesa de utensilios New"::SI;
                                    Salas."Ult Fecha Mesa de Utensilios" := Today;
                                end;
                                Salas.Estado := Salas.Estado::"In Process";
                                Salas."Último producto" := '';
                                Salas."Último Lote" := '';
                                Salas."Último producto descripción" := 'Limpieza periódica';
                                Salas."Fecha último muestreo" := Today;
                                Salas."Hora último muestreo" := Time;
                                Salas.Modify();
                                RegistroLimpieza.Sala := Salas.Sala;
                                RegistroLimpieza.Estado := Salas.Estado;
                                RegistroLimpieza.Producto := Salas."Último producto";
                                RegistroLimpieza."Descripción producto" := Salas."Último producto descripción";
                                RegistroLimpieza.Lotes := 'N/A';
                                RegistroLimpieza.Insert();

                                //ENVIAR MAIL A TODOS LOS DE ALMACÉN DE ESA PLANTA
                                ManufSetup.Get();
                                UserSetup2.SetFilter(Departamento, '=%1', ManufSetup."Almacen Group");
                                if UserSetup2.FindSet() then begin
                                    repeat
                                        Recipients1.Add(UserSetup2."E-Mail");
                                    until UserSetup2.next = 0;
                                end;

                                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong>La sala </strong><span style="color:#04D939">' + Salas.Sala + '</span> necesita firma limpiador debido a limpieza periódica</h2></br></br><center>';
                                Lines := '<h3 style="text-align:center">Nº registro: ' + format(RegistroLimpieza.NMov) + '</h3>';
                                Footer := '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                                EmailMessage.Create(Recipients1, 'Limpieza periódica de la sala ' + Salas.Sala, Body + Lines + Footer, true);
                                Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                            end;
                        end;
                    until Salas.Next() = 0;
                end;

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

    var

}