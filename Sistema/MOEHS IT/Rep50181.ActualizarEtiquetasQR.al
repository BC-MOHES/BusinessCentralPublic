report 50181 "Actualizar Etiquetas QR"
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

                EtiquetasQR: Record "Etiquetas QR";
                ImpresionEtiquetas: Record "Impresion etiquetas";
                intMov: Integer;
            begin

                EtiquetasQR.LockTable();
                EtiquetasQR.SetRange(Impresa, false);
                EtiquetasQR.SetFilter(URL, '<>%1', '');
                if EtiquetasQR.FindSet() then begin
                    repeat
                        //RELLENAR CAMPOS DE LA TABLA DE IMPRESIONES ETIQUETAS DONDE QR CODE ES LA URL
                        ImpresionEtiquetas.Reset();
                        IF ImpresionEtiquetas.FINDLAST THEN
                            intMov := ImpresionEtiquetas."No. impresion" + 1
                        ELSE
                            intMov := 1;
                        ImpresionEtiquetas.INIT;
                        ImpresionEtiquetas."No. impresion" := intMov;
                        ImpresionEtiquetas."No. etiqueta" := EtiquetasQR."No. etiqueta";
                        ImpresionEtiquetas."No. producto" := EtiquetasQR."No. producto";
                        ImpresionEtiquetas.Lote := EtiquetasQR.Lote;
                        ImpresionEtiquetas.Descripcion := EtiquetasQR.Descripcion;
                        ImpresionEtiquetas.Fecha := EtiquetasQR.Fecha;
                        ImpresionEtiquetas.Empresa := EtiquetasQR.Empresa;
                        ImpresionEtiquetas."Dirección empresa" := EtiquetasQR."Dirección empresa";
                        ImpresionEtiquetas.Destino := EtiquetasQR.Destino;
                        ImpresionEtiquetas."Dirección envío" := EtiquetasQR."Dirección envío";
                        ImpresionEtiquetas."Total etiquetas" := EtiquetasQR."Total etiquetas";
                        ImpresionEtiquetas."QR Code" := EtiquetasQR.URL;
                        ImpresionEtiquetas."User ID" := UserId();
                        ImpresionEtiquetas.Formato := 'EXPEDICIONES_QR';
                        ImpresionEtiquetas.INSERT;
                        EtiquetasQR.Impresa := true;
                        EtiquetasQR.Modify();
                    until EtiquetasQR.Next() = 0;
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