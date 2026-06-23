report 50052 "Retest Date"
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
                GroupMember: Record "User Setup";
                ItemLedgerEntry: Record "Item Ledger Entry";
                Qty: Decimal;
                NRegistro: Integer;

                RecVariant: Record "Item Variant";
            begin

                InfoLote.LockTable();
                InfoLote.Reset();
                if InfoLote.FindSet() then begin
                    repeat
                        if InfoLote."Retest Date" <> 0D then begin
                            if InfoLote."Retest Date" < Today then begin
                                if InfoLote.Status = '2' then begin
                                    //-->INC0000143
                                    ItemLedgerEntry.RESET;
                                    ItemLedgerEntry.SETCURRENTKEY("Source Type", "Source No.", "Global Dimension 1 Code", "Global Dimension 2 Code", "Item No.", "Variant Code", "Posting Date");
                                    ItemLedgerEntry.SETRANGE(Open, TRUE);
                                    ItemLedgerEntry.SetRange("Lot No.", InfoLote."Lot No.");
                                    ItemLedgerEntry.SetRange("Item No.", InfoLote."Item No.");
                                    ItemLedgerEntry.SetRange("Variant Code", InfoLote."Variant Code");
                                    Qty := 0;
                                    IF ItemLedgerEntry.FindSet() THEN BEGIN
                                        repeat
                                            Qty += ItemLedgerEntry."Remaining Quantity";
                                        until ItemLedgerEntry.Next() = 0;
                                    end;
                                    //<--INC0000143
                                    if Qty <> 0 then begin
                                        EstadoInicial := InfoLote.Status;
                                        InfoLote.Status := '1';
                                        InfoLote.Muestra := false;

                                        //RECALCULAR Nº ENVASES ALMACÉN
                                        RecVariant.Reset();
                                        if RecVariant.Get(InfoLote."Variant Code", InfoLote."Item No.") then begin
                                            InfoLote."Nº Envases almacén" := InfoLote.Inventory / RecVariant."Cdad. por envase";
                                        end;
                                        InfoLote.Modify();
                                        //añadir cambio
                                        RegistroMovimientoCalidadRec.LockTable();
                                        RegistroMovimientoCalidadRec.Reset();
                                        if RegistroMovimientoCalidadRec.FindLast() then
                                            NRegistro := RegistroMovimientoCalidadRec."No Registro" + 1
                                        else
                                            NRegistro := 1;
                                        RegistroMovimientoCalidadRec.Init();
                                        RegistroMovimientoCalidadRec."No Registro" := NRegistro;
                                        RegistroMovimientoCalidadRec."Código Prod" := InfoLote."Item No.";
                                        InfoLote.CalcFields("Item Description");
                                        RegistroMovimientoCalidadRec."Descripción Lote" := InfoLote."Item Description";
                                        RegistroMovimientoCalidadRec.Tipo := RegistroMovimientoCalidadRec.Tipo::Estado;
                                        recStatus.Reset();
                                        if InfoLote.status <> '' then begin
                                            recStatus.GET(EstadoInicial);
                                            RegistroMovimientoCalidadRec."Valor Original" := recStatus.Description;
                                        end
                                        else
                                            RegistroMovimientoCalidadRec."Valor Original" := '';
                                        recStatus.Reset();
                                        recStatus.get('1');
                                        RegistroMovimientoCalidadRec."Valor Final" := recStatus.Description;
                                        RegistroMovimientoCalidadRec."No. Lote" := InfoLote."Lot No.";
                                        RegistroMovimientoCalidadRec.Usuario := UserId;
                                        RegistroMovimientoCalidadRec."Fecha y Hora" := CurrentDateTime;
                                        RegistroMovimientoCalidadRec."Motivo del cambio" := 'Fecha de retest vencida';
                                        RegistroMovimientoCalidadRec.Insert();

                                        //ENVIAR MAIL A QC
                                        ManufSetup.Get();
                                        GroupMember.Reset();
                                        GroupMember.SetRange(Departamento, ManufSetup."Approving QC Group");
                                        //GroupMember.SetRange("Company Name", CompanyName);
                                        if GroupMember.FindSet() then begin
                                            repeat
                                                Recipients.Add(GroupMember."E-Mail");
                                            until GroupMember.Next() = 0;
                                        end;

                                        //ENVIAR MAIL A ALMACÉN
                                        GroupMember.Reset();
                                        GroupMember.SetRange(Departamento, ManufSetup."Almacen Group");
                                        //GroupMember.SetRange("Company Name", CompanyName);
                                        if GroupMember.FindSet() then begin
                                            repeat
                                                Recipients.Add(GroupMember."E-Mail");
                                            until GroupMember.Next() = 0;
                                        end;

                                        URLText := '<a style="color: green;padding: 15px 25px;text-align: center;display: inline-block;text-decoration: none;border-style: solid;border-color: green" href="' + GETURL(CLIENTTYPE::Web, COMPANYNAME, OBJECTTYPE::Page, 6505, InfoLote) + '">' + 'Pulsar para Abrir Ficha Lote</a>';
                                        Body := '<hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939"><h2 style="text-align:center"><strong> Lote' + InfoLote."Lot No." + ' ha pasado a estado de CUARENTENA </strong></h2></br></br><center>' + URLText + '</center></br></br><center><img src="https://www.moehs.com/wp-content/uploads/2021/06/moehs.svg" width="200" class="center"/></center></br><hr style="height:8px;border-width:0;color:#04D939;background-color:#04D939">';
                                        EmailMessage.Create(Recipients, STRSUBSTNO('Lote %1 del producto %2 ha pasado a estado de CUARENTENA debido a la fecha de retest', InfoLote."Lot No.", InfoLote."Item No."), Body, true);
                                        Email.Send(EmailMessage, Enum::"Email Scenario"::Default);
                                    end;
                                end;
                            end;
                        end;
                    until InfoLote.Next() = 0;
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

