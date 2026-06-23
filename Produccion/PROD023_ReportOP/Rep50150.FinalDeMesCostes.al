report 50150 "Final De Mes Costes"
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

                OutStrPDF: OutStream;
                InStrPDF: InStream;
                OutStrExcel: OutStream;
                InStrExcel: InStream;
                TempBlobPDF: Codeunit "Temp Blob";
                TempBlobExcel: Codeunit "Temp Blob";

                OutStrPDF1: OutStream;
                InStrPDF1: InStream;
                OutStrExcel1: OutStream;
                InStrExcel1: InStream;
                TempBlobPDF1: Codeunit "Temp Blob";
                TempBlobExcel1: Codeunit "Temp Blob";

                OutStrPDF2: OutStream;
                InStrPDF2: InStream;
                OutStrExcel2: OutStream;
                InStrExcel2: InStream;
                TempBlobPDF2: Codeunit "Temp Blob";
                TempBlobExcel2: Codeunit "Temp Blob";

                OutStrPDF3: OutStream;
                InStrPDF3: InStream;
                OutStrExcel3: OutStream;
                InStrExcel3: InStream;
                TempBlobPDF3: Codeunit "Temp Blob";
                TempBlobExcel3: Codeunit "Temp Blob";

                OutStrPDF4: OutStream;
                InStrPDF4: InStream;
                OutStrExcel4: OutStream;
                InStrExcel4: InStream;
                TempBlobPDF4: Codeunit "Temp Blob";
                TempBlobExcel4: Codeunit "Temp Blob";

                OutStrPDF5: OutStream;
                InStrPDF5: InStream;
                OutStrExcel5: OutStream;
                InStrExcel5: InStream;
                TempBlobPDF5: Codeunit "Temp Blob";
                TempBlobExcel5: Codeunit "Temp Blob";

                OutStrPDF6: OutStream;
                InStrPDF6: InStream;
                OutStrExcel6: OutStream;
                InStrExcel6: InStream;
                TempBlobPDF6: Codeunit "Temp Blob";
                TempBlobExcel6: Codeunit "Temp Blob";

                OutStrPDF7: OutStream;
                InStrPDF7: InStream;
                OutStrExcel7: OutStream;
                InStrExcel7: InStream;
                TempBlobPDF7: Codeunit "Temp Blob";
                TempBlobExcel7: Codeunit "Temp Blob";

                OutStrPDF8: OutStream;
                InStrPDF8: InStream;
                OutStrExcel8: OutStream;
                InStrExcel8: InStream;
                TempBlobPDF8: Codeunit "Temp Blob";
                TempBlobExcel8: Codeunit "Temp Blob";

                OutStrPDF9: OutStream;
                InStrPDF9: InStream;
                OutStrExcel9: OutStream;
                InStrExcel9: InStream;
                TempBlobPDF9: Codeunit "Temp Blob";
                TempBlobExcel9: Codeunit "Temp Blob";

                OutStrPDF10: OutStream;
                InStrPDF10: InStream;
                OutStrExcel10: OutStream;
                InStrExcel10: InStream;
                TempBlobPDF10: Codeunit "Temp Blob";
                TempBlobExcel10: Codeunit "Temp Blob";

                OutStrPDF11: OutStream;
                InStrPDF11: InStream;
                OutStrExcel11: OutStream;
                InStrExcel11: InStream;
                TempBlobPDF11: Codeunit "Temp Blob";
                TempBlobExcel11: Codeunit "Temp Blob";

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


                RepCostesMes: Report 50006;
                StatusFilt: Option "Released","Finished";
                ValuationFilt: Option "PMIS","PMP","Last purchase price";

                RepCostesLotes: Report 50007;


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

                Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong> Se han adjuntado los reports de: <ol><li>Costes Mes para OPs Finalizadas y Lanzadas con las valoraciones (PMIS, PMP, Last Purchase Price)</li><li>Costes Lotes para OPs Finalizadas y Lanzadas con las valoraciones (PMIS, PMP, Last Purchase Price)</li></li></ol></h2></br></br></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                // QALines := QALines + '<h3>' + STRSUBSTNO(Text50001, PesadasEliminar."Nº Pesada", PesadasEliminar."Nº Tambor", PesadasEliminar.Lote, PesadasEliminar."Peso Neto") + '</h3>';
                EmailMessage.Create(Recipients, 'REPORTS COSTES FINAL DE MES: ' + UpperCase(CompanyName), Body, true);


                //3)GENERAR REPORTS
                g_MesFilt := DATE2DMY(WorkDate(), 2);
                g_AnoFilt := DATE2DMY(WorkDate(), 3);

                //COSTES MES - FINALIZADA PMIS
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMIS);
                TempBlobPDF.CreateOutStream(OutStrPDF);
                TempBlobExcel.CreateOutStream(OutStrExcel);
                RepCostesMes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF);
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMIS);
                RepCostesMes.SaveAs('{}', ReportFormat::Excel, OutStrExcel);
                if TempBlobPDF.HasValue() then begin
                    TempBlobPDF.CreateInStream(InStrPDF);
                    TempBlobExcel.CreateInStream(InStrExcel);
                    EmailMessage.AddAttachment('CostesMes_Finalizadas_PMIS.pdf', 'PDF', InStrPDF);
                    EmailMessage.AddAttachment('CostesMes_Finalizadas_PMIS.xlsx', 'EXCEL', InStrExcel);
                    intGenerados += 1;
                end;

                //COSTES MES - FINALIZADA PMP
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMP);
                TempBlobPDF1.CreateOutStream(OutStrPDF1);
                TempBlobExcel1.CreateOutStream(OutStrExcel1);
                RepCostesMes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF1);
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMP);
                RepCostesMes.SaveAs('{}', ReportFormat::Excel, OutStrExcel1);
                if TempBlobPDF1.HasValue() then begin
                    TempBlobPDF1.CreateInStream(InStrPDF1);
                    TempBlobExcel1.CreateInStream(InStrExcel1);
                    EmailMessage.AddAttachment('CostesMes_Finalizadas_PMP.pdf', 'PDF', InStrPDF1);
                    EmailMessage.AddAttachment('CostesMes_Finalizadas_PMIP.xlsx', 'EXCEL', InStrExcel1);
                    intGenerados += 1;
                end;

                //COSTES MES - FINALIZADA LAST PURCHASE PRICE
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::"Last purchase price");
                TempBlobPDF2.CreateOutStream(OutStrPDF2);
                TempBlobExcel2.CreateOutStream(OutStrExcel2);
                RepCostesMes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF2);
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::"Last purchase price");
                RepCostesMes.SaveAs('{}', ReportFormat::Excel, OutStrExcel2);
                if TempBlobPDF2.HasValue() then begin
                    TempBlobPDF2.CreateInStream(InStrPDF2);
                    TempBlobExcel2.CreateInStream(InStrExcel2);
                    EmailMessage.AddAttachment('CostesMes_Finalizadas_LastPurchasePrice.pdf', 'PDF', InStrPDF2);
                    EmailMessage.AddAttachment('CostesMes_Finalizadas_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel2);
                    intGenerados += 1;
                end;

                //COSTES MES - LANZADO PMIS
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMIS);
                TempBlobPDF3.CreateOutStream(OutStrPDF3);
                TempBlobExcel3.CreateOutStream(OutStrExcel3);
                RepCostesMes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF3);
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMIS);
                RepCostesMes.SaveAs('{}', ReportFormat::Excel, OutStrExcel3);
                if TempBlobPDF3.HasValue() then begin
                    TempBlobPDF3.CreateInStream(InStrPDF3);
                    TempBlobExcel3.CreateInStream(InStrExcel3);
                    EmailMessage.AddAttachment('CostesMes_Lanzadas_PMIS.pdf', 'PDF', InStrPDF3);
                    EmailMessage.AddAttachment('CostesMes_Lanzadas_PMIS.xlsx', 'EXCEL', InStrExcel3);
                    intGenerados += 1;
                end;

                //COSTES MES - LANZADO PMP
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMP);
                TempBlobPDF4.CreateOutStream(OutStrPDF4);
                TempBlobExcel4.CreateOutStream(OutStrExcel4);
                RepCostesMes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF4);
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMP);
                RepCostesMes.SaveAs('{}', ReportFormat::Excel, OutStrExcel4);
                if TempBlobPDF4.HasValue() then begin
                    TempBlobPDF4.CreateInStream(InStrPDF4);
                    TempBlobExcel4.CreateInStream(InStrExcel4);
                    EmailMessage.AddAttachment('CostesMes_Lanzadas_PMP.pdf', 'PDF', InStrPDF4);
                    EmailMessage.AddAttachment('CostesMes_Lanzadas_PMP.xlsx', 'EXCEL', InStrExcel4);
                    intGenerados += 1;
                end;

                //COSTES MES - LANZADO LAST PURCHASE PRICE
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::"Last purchase price");
                TempBlobPDF5.CreateOutStream(OutStrPDF5);
                TempBlobExcel5.CreateOutStream(OutStrExcel5);
                RepCostesMes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF5);
                Clear(RepCostesMes);
                RepCostesMes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::"Last purchase price");
                RepCostesMes.SaveAs('{}', ReportFormat::Excel, OutStrExcel5);
                if TempBlobPDF5.HasValue() then begin
                    TempBlobPDF5.CreateInStream(InStrPDF5);
                    TempBlobExcel5.CreateInStream(InStrExcel5);
                    EmailMessage.AddAttachment('CostesMes_Lanzadas_LastPurchasePrice.pdf', 'PDF', InStrPDF5);
                    EmailMessage.AddAttachment('CostesMes_Lanzadas_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel5);
                    intGenerados += 1;
                end;

                //COSTES LOTES - FINALIZADO PMIS
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMIS);
                TempBlobPDF6.CreateOutStream(OutStrPDF6);
                TempBlobExcel6.CreateOutStream(OutStrExcel6);
                RepCostesLotes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF6);
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMIS);
                RepCostesLotes.SaveAs('{}', ReportFormat::Excel, OutStrExcel6);
                if TempBlobPDF6.HasValue() then begin
                    TempBlobPDF6.CreateInStream(InStrPDF6);
                    TempBlobExcel6.CreateInStream(InStrExcel6);
                    EmailMessage.AddAttachment('CostesLotes_Finalizadas_PMIS.pdf', 'PDF', InStrPDF6);
                    EmailMessage.AddAttachment('CostesLotes_Finalizadas_PMIS.xlsx', 'EXCEL', InStrExcel6);
                    intGenerados += 1;
                end;

                //COSTES LOTES - FINALIZADO PMP
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMP);
                TempBlobPDF7.CreateOutStream(OutStrPDF7);
                TempBlobExcel7.CreateOutStream(OutStrExcel7);
                RepCostesLotes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF7);
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::PMP);
                RepCostesLotes.SaveAs('{}', ReportFormat::Excel, OutStrExcel7);
                if TempBlobPDF7.HasValue() then begin
                    TempBlobPDF7.CreateInStream(InStrPDF7);
                    TempBlobExcel7.CreateInStream(InStrExcel7);
                    EmailMessage.AddAttachment('CostesLotes_Finalizadas_PMP.pdf', 'PDF', InStrPDF7);
                    EmailMessage.AddAttachment('CostesLotes_Finalizadas_PMIP.xlsx', 'EXCEL', InStrExcel7);
                    intGenerados += 1;
                end;

                //COSTES LOTES - FINALIZADO LAST PURCHASE PRICE
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::"Last purchase price");
                TempBlobPDF8.CreateOutStream(OutStrPDF8);
                TempBlobExcel8.CreateOutStream(OutStrExcel8);
                RepCostesLotes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF8);
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Finished, ValuationFilt::"Last purchase price");
                RepCostesLotes.SaveAs('{}', ReportFormat::Excel, OutStrExcel8);
                if TempBlobPDF8.HasValue() then begin
                    TempBlobPDF8.CreateInStream(InStrPDF8);
                    TempBlobExcel8.CreateInStream(InStrExcel8);
                    EmailMessage.AddAttachment('CostesLotes_Finalizadas_LastPurchasePrice.pdf', 'PDF', InStrPDF8);
                    EmailMessage.AddAttachment('CostesLotes_Finalizadas_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel8);
                    intGenerados += 1;
                end;

                //COSTES LOTES - LANZADO PMIS
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMIS);
                TempBlobPDF9.CreateOutStream(OutStrPDF9);
                TempBlobExcel9.CreateOutStream(OutStrExcel9);
                RepCostesLotes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF9);
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMIS);
                RepCostesLotes.SaveAs('{}', ReportFormat::Excel, OutStrExcel9);
                if TempBlobPDF9.HasValue() then begin
                    TempBlobPDF9.CreateInStream(InStrPDF9);
                    TempBlobExcel9.CreateInStream(InStrExcel9);
                    EmailMessage.AddAttachment('CostesLotes_Lanzadas_PMIS.pdf', 'PDF', InStrPDF9);
                    EmailMessage.AddAttachment('CostesLotes_Lanzadas_PMIS.xlsx', 'EXCEL', InStrExcel9);
                    intGenerados += 1;
                end;

                //COSTES LOTES - LANZADO PMP
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMP);
                TempBlobPDF10.CreateOutStream(OutStrPDF10);
                TempBlobExcel10.CreateOutStream(OutStrExcel10);
                RepCostesLotes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF10);
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::PMP);
                RepCostesLotes.SaveAs('{}', ReportFormat::Excel, OutStrExcel10);
                if TempBlobPDF10.HasValue() then begin
                    TempBlobPDF10.CreateInStream(InStrPDF10);
                    TempBlobExcel10.CreateInStream(InStrExcel10);
                    EmailMessage.AddAttachment('CostesLotes_Lanzadas_PMP.pdf', 'PDF', InStrPDF10);
                    EmailMessage.AddAttachment('CostesLotes_Lanzadas_PMP.xlsx', 'EXCEL', InStrExcel10);
                    intGenerados += 1;
                end;

                //COSTES LOTES - LANZADO LAST PURCHASE PRICE
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::"Last purchase price");
                TempBlobPDF11.CreateOutStream(OutStrPDF11);
                TempBlobExcel11.CreateOutStream(OutStrExcel11);
                RepCostesLotes.SaveAs('{}', ReportFormat::Pdf, OutStrPDF11);
                Clear(RepCostesLotes);
                RepCostesLotes.SetValores(g_AnoFilt, g_MesFilt, StatusFilt::Released, ValuationFilt::"Last purchase price");
                RepCostesLotes.SaveAs('{}', ReportFormat::Excel, OutStrExcel11);
                if TempBlobPDF11.HasValue() then begin
                    TempBlobPDF11.CreateInStream(InStrPDF11);
                    TempBlobExcel11.CreateInStream(InStrExcel11);
                    EmailMessage.AddAttachment('CostesLotes_Lanzadas_LastPurchasePrice.pdf', 'PDF', InStrPDF11);
                    EmailMessage.AddAttachment('CostesLotes_Lanzadas_LastPurchasePrice.xlsx', 'EXCEL', InStrExcel11);
                    intGenerados += 1;
                end;


                Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                // end;
            end;
        }
    }
}