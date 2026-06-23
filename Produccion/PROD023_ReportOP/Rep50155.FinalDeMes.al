report 50155 "Final De Mes"
{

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
                Body2: Text;
                ManufSetup: Record "Manufacturing Setup";
                UserSetup2: Record "User Setup";
                GroupMember: Record "User Setup";
                ItemLedgerEntry: Record "Item Ledger Entry";
                Qty: Decimal;
                NRegistro: Integer;

                RecVariant: Record "Item Variant";

                //VALOR AÑADIDO
                ValAn: Report "Calc value added costs";

                //REPORTS
                ReportInventario: Report "Inventario Productos New";
                g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
                g_ItemType: Option " ","MP","PA/PI";
                FileNamePDF: Text;
                FileNameExcel: Text;

                ReportMesEnCurso: Report "Mes en Curso OP";
                ReportDepreciacion: Report "Inventario Depreciacion";

                ReportHorasRegistradas: Report "Horas Registradas";
                ReportHorasRegistradasExcel: Report "Horas Registradas";

                //INVENTARIO MP - PMIS
                OutStrPDF: OutStream;
                InStrPDF: InStream;
                OutStrExcel: OutStream;
                InStrExcel: InStream;
                TempBlobPDF: Codeunit "Temp Blob";
                TempBlobExcel: Codeunit "Temp Blob";

                //INVENTARIO MP - PMP
                OutStrPDF1: OutStream;
                InStrPDF1: InStream;
                OutStrExcel1: OutStream;
                InStrExcel1: InStream;
                TempBlobPDF1: Codeunit "Temp Blob";
                TempBlobExcel1: Codeunit "Temp Blob";

                //INVENTARIO MP - LAST PURCHASE PRICE
                OutStrPDF2: OutStream;
                InStrPDF2: InStream;
                OutStrExcel2: OutStream;
                InStrExcel2: InStream;
                TempBlobPDF2: Codeunit "Temp Blob";
                TempBlobExcel2: Codeunit "Temp Blob";

                //INVENTARIO PA/PI - PMIS
                OutStrPDF3: OutStream;
                InStrPDF3: InStream;
                OutStrExcel3: OutStream;
                InStrExcel3: InStream;
                TempBlobPDF3: Codeunit "Temp Blob";
                TempBlobExcel3: Codeunit "Temp Blob";

                //INVENTARIO PA/PI - PMP
                OutStrPDF4: OutStream;
                InStrPDF4: InStream;
                OutStrExcel4: OutStream;
                InStrExcel4: InStream;
                TempBlobPDF4: Codeunit "Temp Blob";
                TempBlobExcel4: Codeunit "Temp Blob";

                //INVENTARIO PA/PI - LAST PURCHASE PRICE
                OutStrPDF5: OutStream;
                InStrPDF5: InStream;
                OutStrExcel5: OutStream;
                InStrExcel5: InStream;
                TempBlobPDF5: Codeunit "Temp Blob";
                TempBlobExcel5: Codeunit "Temp Blob";

                //MES EN CURSO - PMIS
                OutStrPDF6: OutStream;
                InStrPDF6: InStream;
                OutStrExcel6: OutStream;
                InStrExcel6: InStream;
                TempBlobPDF6: Codeunit "Temp Blob";
                TempBlobExcel6: Codeunit "Temp Blob";

                //MES EN CURSO - PMP
                OutStrPDF7: OutStream;
                InStrPDF7: InStream;
                OutStrExcel7: OutStream;
                InStrExcel7: InStream;
                TempBlobPDF7: Codeunit "Temp Blob";
                TempBlobExcel7: Codeunit "Temp Blob";

                //MES EN CURSO - LAST PURCHASE PRICE
                OutStrPDF8: OutStream;
                InStrPDF8: InStream;
                OutStrExcel8: OutStream;
                InStrExcel8: InStream;
                TempBlobPDF8: Codeunit "Temp Blob";
                TempBlobExcel8: Codeunit "Temp Blob";

                //HORAS REGISTRADAS
                OutStrPDF9: OutStream;
                InStrPDF9: InStream;
                OutStrExcel9: OutStream;
                InStrExcel9: InStream;
                TempBlobPDF9: Codeunit "Temp Blob";
                TempBlobExcel9: Codeunit "Temp Blob";

                //INVENTARIO DEPRECIACION - PMIS
                OutStrPDF10: OutStream;
                InStrPDF10: InStream;
                OutStrExcel10: OutStream;
                InStrExcel10: InStream;
                TempBlobPDF10: Codeunit "Temp Blob";
                TempBlobExcel10: Codeunit "Temp Blob";

                //INVENTARIO DEPRECIACION - PMP
                OutStrPDF11: OutStream;
                InStrPDF11: InStream;
                OutStrExcel11: OutStream;
                InStrExcel11: InStream;
                TempBlobPDF11: Codeunit "Temp Blob";
                TempBlobExcel11: Codeunit "Temp Blob";

                //INVENTARIO DEPRECIACION - LAST PURCHASE PRICE
                OutStrPDF12: OutStream;
                InStrPDF12: InStream;
                OutStrExcel12: OutStream;
                InStrExcel12: InStream;
                TempBlobPDF12: Codeunit "Temp Blob";
                TempBlobExcel12: Codeunit "Temp Blob";

                FechaHoy: Date;
                FechaInicio: Date;
                FechaFin: Date;
                XmlParametros: Text;

                PrimerDiaMesSiguiente: Date;
                RecEntradaHoras: Record "Entrada Horas";
                RecRef: RecordRef;

                //VARIABLES NUMÉRICAS
                intTotal: Integer;
                intGenerados: Integer;

                cduCostesMoehs: Codeunit FuncionesCostesMOEHS;
                recTempMesenCurso: Record "Mes en Curso OP" temporary;

                g_KilosEnCursoTotal: Decimal;
                g_KilosAcabadoTotal: Decimal;
                g_HorasEnCursoTotal: Decimal;
                g_HorasAcabadasTotal: Decimal;
                g_DQOEnCursoTotal: Decimal;
                g_DQOAcabadoTotal: Decimal;
                g_ResiduosEnCursoTotal: Decimal;
                g_ResiduosAcabadoTotal: Decimal;
                g_RealEnCursoTotal: Decimal;
                g_RealAcabadoTotal: Decimal;
                g_HorasImporteEnCursoTotal: Decimal;
                g_HorasImporteAcabadasTotal: Decimal;
                g_DQOImporteEnCursoTotal: Decimal;
                g_DQOImporteAcabadoTotal: Decimal;
                g_ResiduosImporteEnCursoTotal: Decimal;
                g_ResiduosIporteAcabadoTotal: Decimal;
                g_Empresa: Text[100];
                //g_TipoValoracion: Option "PMIS","PMP","Last purchase price";
                g_FechaEjecucion: Date;
                g_Usuario: Code[50];
                g_MesFilt: Enum "Recurrence - Month";
                g_AnoFilt: Integer;

                recTempInvetarioPA: Record "Temp informes OP" temporary;
                RepPMISPMP_1: Report "Calc PMIS and PMP";
                RepPMISPMP_2: Report "Calc PMIS and PMP";
                VarType: Option "PMP","PMIS","PMIS MOEHS";

                recTempInvetarioDepr: Record "Temp informes OP" temporary;


            begin
                //1)COMPROBAR SI ES FINAL DE MES
                // IF TODAY = CALCDATE('<CM>', TODAY) THEN begin
                //2)CAMBIAR FECHAS DE REGISTRO
                //ADMIN
                ManufSetup.Get();
                GroupMember.Reset();
                GroupMember.SetRange(Departamento, ManufSetup."Admin Group");
                //GroupMember.SetRange("Company Name", '');
                if GroupMember.FindSet() then begin
                    repeat
                        Recipients.Add(GroupMember."E-Mail");
                    until GroupMember.Next() = 0;
                end;

                //RESTO DE USUARIOS
                GroupMember.Reset();
                GroupMember.SetFilter(Departamento, '<>%1', ManufSetup."Admin Group");
                if GroupMember.FindSet() then begin
                    repeat
                        PrimerDiaMesSiguiente := CALCDATE('1M', WORKDATE - DATE2DMY(WORKDATE, 1) + 1);
                        GroupMember."Allow Posting From" := PrimerDiaMesSiguiente;
                        GroupMember."Allow Posting To" := CALCDATE('-1D', CALCDATE('1M', PrimerDiaMesSiguiente));
                        GroupMember.Modify();
                    until GroupMember.Next() = 0;
                end;

                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong> Se han adjuntado los reports de: <ol><li>Inventario de MP y PA/PI con las diferentes valoraciones (PMIS, PMP, Last Purchase Price)</li> <li>Report Mes en Curso con las diferentes valoraciones (PMIS, PMP, Last Purchase Price)</li><li>Report Horas Registradas de este mes </li></ol><br> Se han cambiado las fechas de registros de todos los usuarios/as para el nuevo mes</strong></h2></br></br></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                // QALines := QALines + '<h3>' + STRSUBSTNO(Text50001, PesadasEliminar."Nº Pesada", PesadasEliminar."Nº Tambor", PesadasEliminar.Lote, PesadasEliminar."Peso Neto") + '</h3>';
                EmailMessage.Create(Recipients, 'REPORTS FINAL DE MES: ' + UpperCase(CompanyName), Body, true);

                //EJECUTAR REPORT PMIS/PMP
                RepPMISPMP_1.SetValoracion(VarType::PMP, CALCDATE('<-CM>', WorkDate()), CALCDATE('<+CM>', WorkDate()));
                RepPMISPMP_1.UseRequestPage(false);
                RepPMISPMP_1.RunModal();

                RepPMISPMP_2.SetValoracion(VarType::"PMIS MOEHS", CALCDATE('<-CM>', WorkDate()), CALCDATE('<+CM>', WorkDate()));
                RepPMISPMP_2.UseRequestPage(false);
                RepPMISPMP_2.RunModal();



                //EJECUTAR REPORT VALOR AÑADIDO
                ValAn.SetValues(Date2DMY(WorkDate(), 2), Date2DMY(WorkDate(), 3));
                ValAn.UseRequestPage(false);
                ValAn.RunModal();


                //3)GENERAR REPORTS
                g_MesFilt := DATE2DMY(WorkDate(), 2);
                g_AnoFilt := DATE2DMY(WorkDate(), 3);

                //INVENTARIO MP - PMIS
                cduCostesMoehs.InventarioPAReport(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::MP);
                intTotal += 1;
                TempBlobPDF.CreateOutStream(OutStrPDF);
                TempBlobExcel.CreateOutStream(OutStrExcel);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::MP);
                ReportInventario.SaveAs('{}', ReportFormat::Pdf, OutStrPDF);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::MP);
                ReportInventario.SaveAs('{}', ReportFormat::Excel, OutStrExcel);
                if TempBlobPDF.HasValue() then begin
                    TempBlobPDF.CreateInStream(InStrPDF);
                    TempBlobExcel.CreateInStream(InStrExcel);
                    EmailMessage.AddAttachment('Inventario_MP_PMIS.pdf', 'PDF', InStrPDF);
                    EmailMessage.AddAttachment('Inventario_MP_PMIS.xlsx', 'EXCEL', InStrExcel);
                    intGenerados += 1;
                end;

                //INVENTARIO MP - PMP
                cduCostesMoehs.InventarioPAReport(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::MP);
                intTotal += 1;
                TempBlobPDF1.CreateOutStream(OutStrPDF1);
                TempBlobExcel1.CreateOutStream(OutStrExcel1);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::MP);
                ReportInventario.SaveAs('{}', ReportFormat::Pdf, OutStrPDF1);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::MP);
                ReportInventario.SaveAs('{}', ReportFormat::Excel, OutStrExcel1);
                if TempBlobPDF1.HasValue() then begin
                    TempBlobPDF1.CreateInStream(InStrPDF1);
                    TempBlobExcel1.CreateInStream(InStrExcel1);
                    EmailMessage.AddAttachment('Inventario_MP_PMP.pdf', 'PDF', InStrPDF1);
                    EmailMessage.AddAttachment('Inventario_MP_PMP.xlsx', 'EXCEL', InStrExcel1);
                    intGenerados += 1;
                end;

                //INVENTARIO MP - LAST PURCHASE PRICE
                cduCostesMoehs.InventarioPAReport(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::MP);
                intTotal += 1;
                TempBlobPDF2.CreateOutStream(OutStrPDF2);
                TempBlobExcel2.CreateOutStream(OutStrExcel2);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::MP);
                ReportInventario.SaveAs('{}', ReportFormat::Pdf, OutStrPDF2);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::MP);
                ReportInventario.SaveAs('{}', ReportFormat::Excel, OutStrExcel2);
                if TempBlobPDF2.HasValue() then begin
                    TempBlobPDF2.CreateInStream(InStrPDF2);
                    TempBlobExcel2.CreateInStream(InStrExcel2);
                    EmailMessage.AddAttachment('Inventario_MP_LastPurchasePrice.pdf', 'PDF', InStrPDF2);
                    EmailMessage.AddAttachment('Inventario_MP_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel2);
                    intGenerados += 1;
                end;

                // //INVENTARIO PA/PI - PMIS
                cduCostesMoehs.InventarioPAReport(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::"PA/PI");
                intTotal += 1;
                Clear(ReportInventario);
                TempBlobPDF3.CreateOutStream(OutStrPDF3);
                TempBlobExcel3.CreateOutStream(OutStrExcel3);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::"PA/PI");
                ReportInventario.SaveAs('{}', ReportFormat::Pdf, OutStrPDF3);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::"PA/PI");
                ReportInventario.SaveAs('{}', ReportFormat::Excel, OutStrExcel3);
                if TempBlobPDF3.HasValue() then begin
                    TempBlobPDF3.CreateInStream(InStrPDF3);
                    TempBlobExcel3.CreateInStream(InStrExcel3);
                    EmailMessage.AddAttachment('Inventario_PA_PI_PMIS.pdf', 'PDF', InStrPDF3);
                    EmailMessage.AddAttachment('Inventario_PA_PI_PMIS.xlsx', 'EXCEL', InStrExcel3);
                    intGenerados += 1;
                end;

                // //INVENTARIO PA/PI - PMP
                cduCostesMoehs.InventarioPAReport(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::"PA/PI");
                intTotal += 1;
                Clear(ReportInventario);
                TempBlobPDF4.CreateOutStream(OutStrPDF4);
                TempBlobExcel4.CreateOutStream(OutStrExcel4);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::"PA/PI");
                ReportInventario.SaveAs('{}', ReportFormat::Pdf, OutStrPDF4);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::"PA/PI");
                ReportInventario.SaveAs('{}', ReportFormat::Excel, OutStrExcel4);
                if TempBlobPDF4.HasValue() then begin
                    TempBlobPDF4.CreateInStream(InStrPDF4);
                    TempBlobExcel4.CreateInStream(InStrExcel4);
                    EmailMessage.AddAttachment('Inventario_PA_PI_PMP.pdf', 'PDF', InStrPDF4);
                    EmailMessage.AddAttachment('Inventario_PA_PI_PMP.xlsx', 'EXCEL', InStrExcel4);
                    intGenerados += 1;
                end;

                // //INVENTARIO PA/PI - LAST PURCHASE PRICE
                cduCostesMoehs.InventarioPAReport(recTempInvetarioPA, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::"PA/PI");
                intTotal += 1;
                Clear(ReportInventario);
                TempBlobPDF5.CreateOutStream(OutStrPDF5);
                TempBlobExcel5.CreateOutStream(OutStrExcel5);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::"PA/PI");
                ReportInventario.SaveAs('{}', ReportFormat::Pdf, OutStrPDF5);
                Clear(ReportInventario);
                ReportInventario.RellenarDatos(recTempInvetarioPA, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::"PA/PI");
                ReportInventario.SaveAs('{}', ReportFormat::Excel, OutStrExcel5);
                if TempBlobPDF5.HasValue() then begin
                    TempBlobPDF5.CreateInStream(InStrPDF5);
                    TempBlobExcel5.CreateInStream(InStrExcel5);
                    EmailMessage.AddAttachment('Inventario_PA_PI_LastPurchasePrice.pdf', 'PDF', InStrPDF5);
                    EmailMessage.AddAttachment('Inventario_PA_PI_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel5);
                    intGenerados += 1;
                end;

                //MES EN CURSO - PMIS
                //VARIABLES GLOBALES DE MES, AÑO Y VALORACIÓN SE PONEN DIRECTAMENTE
                cduCostesMoehs.MesEnCursoReport(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::PMIS,
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);



                intTotal += 1;
                Clear(ReportMesEnCurso);
                TempBlobPDF6.CreateOutStream(OutStrPDF6);
                TempBlobExcel6.CreateOutStream(OutStrExcel6);
                ReportMesEnCurso.RellenarDatos(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::PMIS,
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                ReportMesEnCurso.SaveAs('{}', ReportFormat::Pdf, OutStrPDF6);
                Clear(ReportMesEnCurso);
                ReportMesEnCurso.RellenarDatos(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::PMIS,
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                ReportMesEnCurso.SaveAs('{}', ReportFormat::Excel, OutStrExcel6);
                if TempBlobPDF6.HasValue() then begin
                    TempBlobPDF6.CreateInStream(InStrPDF6);
                    TempBlobExcel6.CreateInStream(InStrExcel6);
                    EmailMessage.AddAttachment('MesEnCurso_PMIS.pdf', 'PDF', InStrPDF6);
                    EmailMessage.AddAttachment('MesEnCurso_PMIS.xlsx', 'EXCEL', InStrExcel6);
                    intGenerados += 1;
                end;

                //MES EN CURSO - PMP
                cduCostesMoehs.MesEnCursoReport(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::PMP,
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                intTotal += 1;
                Clear(ReportMesEnCurso);
                TempBlobPDF7.CreateOutStream(OutStrPDF7);
                TempBlobExcel7.CreateOutStream(OutStrExcel7);
                ReportMesEnCurso.RellenarDatos(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::PMP,
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                ReportMesEnCurso.SaveAs('{}', ReportFormat::Pdf, OutStrPDF7);
                Clear(ReportMesEnCurso);
                ReportMesEnCurso.RellenarDatos(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::PMP,
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                ReportMesEnCurso.SaveAs('{}', ReportFormat::Excel, OutStrExcel7);
                if TempBlobPDF7.HasValue() then begin
                    TempBlobPDF7.CreateInStream(InStrPDF7);
                    TempBlobExcel7.CreateInStream(InStrExcel7);
                    EmailMessage.AddAttachment('MesEnCurso_PMP.pdf', 'PDF', InStrPDF7);
                    EmailMessage.AddAttachment('MesEnCurso_PMP.xlsx', 'EXCEL', InStrExcel7);
                    intGenerados += 1;
                end;

                //MES EN CURSO - LAST PURCHASE PRICE
                cduCostesMoehs.MesEnCursoReport(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::"Last purchase price",
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                intTotal += 1;
                Clear(ReportMesEnCurso);
                TempBlobPDF8.CreateOutStream(OutStrPDF8);
                TempBlobExcel8.CreateOutStream(OutStrExcel8);
                ReportMesEnCurso.RellenarDatos(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::"Last purchase price",
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                ReportMesEnCurso.SaveAs('{}', ReportFormat::Pdf, OutStrPDF8);
                Clear(ReportMesEnCurso);
                ReportMesEnCurso.RellenarDatos(recTempMesEncurso,
                            g_KilosEnCursoTotal,
                            g_KilosAcabadoTotal,
                            g_HorasEnCursoTotal,
                            g_HorasAcabadasTotal,
                            g_DQOEnCursoTotal,
                            g_DQOAcabadoTotal,
                            g_ResiduosEnCursoTotal,
                            g_ResiduosAcabadoTotal,
                            g_RealEnCursoTotal,
                            g_RealAcabadoTotal,
                            g_HorasImporteEnCursoTotal,
                            g_HorasImporteAcabadasTotal,
                            g_DQOImporteEnCursoTotal,
                            g_DQOImporteAcabadoTotal,
                            g_ResiduosImporteEnCursoTotal,
                            g_ResiduosIporteAcabadoTotal,
                            g_Empresa,
                            g_TipoValoracion::"Last purchase price",
                            g_FechaEjecucion,
                            g_Usuario,
                            g_MesFilt,
                            g_AnoFilt);
                ReportMesEnCurso.SaveAs('{}', ReportFormat::Excel, OutStrExcel8);
                if TempBlobPDF8.HasValue() then begin
                    TempBlobPDF8.CreateInStream(InStrPDF8);
                    TempBlobExcel8.CreateInStream(InStrExcel8);
                    EmailMessage.AddAttachment('MesEnCurso_LastPurchasePrice.pdf', 'PDF', InStrPDF8);
                    EmailMessage.AddAttachment('MesEnCurso_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel8);
                    intGenerados += 1;
                end;

                //INVENTARIO DEPRECIACION - PMIS
                cduCostesMoehs.InventarioDepreciacionReport(recTempInvetarioDepr, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::" ");
                Clear(ReportDepreciacion);
                TempBlobPDF9.CreateOutStream(OutStrPDF9);
                TempBlobExcel9.CreateOutStream(OutStrExcel9);
                ReportDepreciacion.RellenarDatos(recTempInvetarioDepr, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::" ");
                ReportDepreciacion.SaveAs('{}', ReportFormat::Pdf, OutStrPDF9);
                Clear(ReportDepreciacion);
                ReportDepreciacion.RellenarDatos(recTempInvetarioDepr, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMIS, g_ItemType::" ");
                ReportDepreciacion.SaveAs('{}', ReportFormat::Excel, OutStrExcel9);
                if TempBlobPDF9.HasValue() then begin
                    TempBlobPDF9.CreateInStream(InStrPDF9);
                    TempBlobExcel9.CreateInStream(InStrExcel9);
                    EmailMessage.AddAttachment('InventarioDepreciacion_PMIS.pdf', 'PDF', InStrPDF9);
                    EmailMessage.AddAttachment('InventarioDepreciacion_PMIS.xlsx', 'EXCEL', InStrExcel9);
                    intGenerados += 1;
                end;

                //INVENTARIO DEPRECIACION - PMP
                cduCostesMoehs.InventarioDepreciacionReport(recTempInvetarioDepr, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::" ");
                Clear(ReportDepreciacion);
                TempBlobPDF10.CreateOutStream(OutStrPDF10);
                TempBlobExcel10.CreateOutStream(OutStrExcel10);
                ReportDepreciacion.RellenarDatos(recTempInvetarioDepr, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::" ");
                ReportDepreciacion.SaveAs('{}', ReportFormat::Pdf, OutStrPDF10);
                Clear(ReportDepreciacion);
                ReportDepreciacion.RellenarDatos(recTempInvetarioDepr, g_MesFilt, g_AnoFilt, g_TipoValoracion::PMP, g_ItemType::" ");
                ReportDepreciacion.SaveAs('{}', ReportFormat::Excel, OutStrExcel10);
                if TempBlobPDF10.HasValue() then begin
                    TempBlobPDF10.CreateInStream(InStrPDF10);
                    TempBlobExcel10.CreateInStream(InStrExcel10);
                    EmailMessage.AddAttachment('InventarioDepreciacion_PMP.pdf', 'PDF', InStrPDF10);
                    EmailMessage.AddAttachment('InventarioDepreciacion_PMP.xlsx', 'EXCEL', InStrExcel10);
                    intGenerados += 1;
                end;

                //INVENTARIO DEPRECIACION - LAST PURCHASE PRICE
                cduCostesMoehs.InventarioDepreciacionReport(recTempInvetarioDepr, g_Empresa, g_FechaEjecucion, g_Usuario, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::" ");
                Clear(ReportDepreciacion);
                TempBlobPDF10.CreateOutStream(OutStrPDF11);
                TempBlobExcel10.CreateOutStream(OutStrExcel11);
                ReportDepreciacion.RellenarDatos(recTempInvetarioDepr, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::" ");
                ReportDepreciacion.SaveAs('{}', ReportFormat::Pdf, OutStrPDF11);
                Clear(ReportDepreciacion);
                ReportDepreciacion.RellenarDatos(recTempInvetarioDepr, g_MesFilt, g_AnoFilt, g_TipoValoracion::"Last purchase price", g_ItemType::" ");
                ReportDepreciacion.SaveAs('{}', ReportFormat::Excel, OutStrExcel11);
                if TempBlobPDF11.HasValue() then begin
                    TempBlobPDF11.CreateInStream(InStrPDF11);
                    TempBlobExcel11.CreateInStream(InStrExcel11);
                    EmailMessage.AddAttachment('InventarioDepreciacion_LastPurchasePrice.pdf', 'PDF', InStrPDF11);
                    EmailMessage.AddAttachment('InventarioDepreciacion_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel11);
                    intGenerados += 1;
                end;

                // //HORAS REGISTRADAS
                FechaHoy := WORKDATE; // Obtiene la fecha actual

                // Obtener el primer día del mes actual
                FechaInicio := FechaHoy - DATE2DMY(FechaHoy, 1) + 1;

                // Obtener el último día del mes actual
                FechaFin := CALCDATE('-1D', CALCDATE('1M', FechaInicio));
                intTotal += 1;

                TempBlobPDF9.CreateOutStream(OutStrPDF9);
                TempBlobExcel9.CreateOutStream(OutStrExcel9);
                RecEntradaHoras.Reset();
                RecEntradaHoras.SETRANGE(Date, FechaInicio, FechaFin);

                if RecEntradaHoras.FindSet() then begin

                    // Convertir la variable RecVentas a RecordRef
                    RecRef.GETTABLE(RecEntradaHoras);

                    ReportHorasRegistradas.SaveAs('{}', ReportFormat::Pdf, OutStrPDF9, RecRef);
                    ReportHorasRegistradasExcel.SaveAs(XmlParametros, ReportFormat::Excel, OutStrExcel9, RecRef);
                    TempBlobPDF9.CreateInStream(InStrPDF9);
                    TempBlobExcel9.CreateInStream(InStrExcel9);
                    if not TempBlobPDF9.HasValue then
                        Error('El reporte PDF se generó vacío.');

                    if not TempBlobExcel9.HasValue then
                        Error('El reporte Excel se generó vacío.');
                    EmailMessage.AddAttachment('HorasRegistradas.pdf', 'PDF', InStrPDF9);
                    EmailMessage.AddAttachment('HorasRegistradas.xlsx', 'EXCEL', InStrExcel9);
                    intGenerados += 1;
                end;




                Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                // end;
            end;
        }
    }
}