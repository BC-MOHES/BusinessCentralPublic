pageextension 50017 "Ext.Lot No. Information List" extends "Lot No. Information List"
{


    layout
    {
        addafter(Description)
        {
            field(Status; Status)
            {
                ApplicationArea = all;
            }
            field("External Lot No."; "External Lot No.")
            {
                ApplicationArea = all;
            }
            field(Comment; Comment)
            {
                ToolTip = 'Specifies that a comment has been recorded for the lot number.';
                ApplicationArea = all;
            }
            field(Quantity; Quantity)
            {
                ToolTip = 'Specifies the inventory quantity of the specified lot number.';
                Visible = true;
                ApplicationArea = all;
            }
        }
    }


    actions
    {
        addafter(Navigate)
        {
            // action("Unificar Cubas")
            // {
            //     Caption = 'Unificar Cubas';
            //     ApplicationArea = All;
            //     Image = Create;
            //     Visible = false;
            //     trigger OnAction()
            //     var
            //         LotInformationRec: record "Lot No. Information";
            //         LotInformationRec_2: record "Lot No. Information";
            //         LotInformationPage: page "Lot No. Information List";
            //         auxItemNo: Code[20];
            //         auxVariant: Code[10];
            //         iterator: Integer;
            //         checkEqualItem: Boolean;
            //         checkBulkItem: Boolean;
            //         checkDisponible: Boolean;
            //         RecItem: Record Item;
            //         auxDate: Date;
            //         auxDate_2: Date;
            //         rec: Integer;
            //         Cod50000: Codeunit Events;
            //         auxLote: Code[20];
            //         auxQty: Decimal;
            //         ManufSetup: Record "Manufacturing Setup";
            //         InfoLoteAlmacenRec: Record InfoLoteAlmacen;
            //     begin
            //         CurrPage.SetSelectionFilter(LotInformationRec);
            //         CurrPage.SetSelectionFilter(LotInformationRec_2);

            //         if Confirm('¿Desea unificar cubas?', true) then begin
            //             if LotInformationRec.Count > 1 then begin
            //                 if LotInformationRec.FindSet() then
            //                     iterator := 0;
            //                 repeat
            //                     if iterator = 0 then begin
            //                         auxItemNo := LotInformationRec."Item No.";
            //                         auxVariant := LotInformationRec."Variant Code";
            //                         iterator += 1;
            //                         if (LotInformationRec.Status <> '2') then begin
            //                             checkDisponible := false;
            //                             Message('Lote no disponible');
            //                             break
            //                         end
            //                         else
            //                             checkDisponible := true;
            //                     end
            //                     else begin
            //                         //SI TIENEN LOS MISMOS NÚMEROS DE PRODUCTO Y MISMA VARIANTE
            //                         if (LotInformationRec."Item No." = auxItemNo) and (LotInformationRec."Variant Code" = auxVariant) then begin
            //                             checkEqualItem := true;
            //                             //MIRAR SI LOTE DISPONIBLE = 2
            //                             if (LotInformationRec.Status <> '2') then begin
            //                                 checkDisponible := false;
            //                                 Message('Lote no disponible');
            //                                 break
            //                             end
            //                             else
            //                                 checkDisponible := true;
            //                         end
            //                         //NO TIENEN EL MISMO NÚMERO DE PRODUCTO O VARIANTE O ALGÚN LOTE NO ESTÁ DISPONIBLE
            //                         else begin
            //                             checkEqualItem := false;
            //                             break
            //                         end;
            //                     end;
            //                 until LotInformationRec.Next() = 0;

            //                 if checkDisponible = true then begin
            //                     if checkEqualItem = false then
            //                         Message('Lotes con diferente Nº de Producto y Variante')
            //                     else begin
            //                         if RecItem.Get(auxItemNo) then begin
            //                             if RecItem.Bulk = false then begin
            //                                 checkBulkItem := false;
            //                                 Message('Producto no es de Cubas');

            //                             end
            //                             else begin
            //                                 //AÑADIR FUNCIONALIDAD DE UNIFICAR LAS CUBAS CON AJUSTES POSITIVOS Y NEGATIVOS SEGÚN CORRESPONDA
            //                                 //AJUSTE NEGATIVOS DE TODOS LOS LOS LOTES MENOS EL ÚLTIMO QUE TENDRÁ AJUSTE POSITIVO --> ENTRY DATE
            //                                 //SI ENTRY DATE ES LA MISMA, MIRAR EN MOVIMIENTO DE PRODUCTO Y COGER EL QUE TENGA Nº MOV MÁS ALTO
            //                                 if LotInformationRec.FindSet() then begin
            //                                     auxDate := WorkDate();
            //                                     repeat
            //                                         if LotInformationRec."Entry Date" >= auxDate then begin
            //                                             //guardar número de lote
            //                                             auxLote := LotInformationRec."Lot No.";
            //                                             auxDate := LotInformationRec."Entry Date";
            //                                         end;
            //                                     until LotInformationRec.Next() = 0;
            //                                 end;
            //                                 //AJUSTES NEGATIVOS
            //                                 LotInformationRec_2.SetFilter("Lot No.", '<>%1', auxLote);
            //                                 auxQty := 0;
            //                                 ManufSetup.Get('');
            //                                 if LotInformationRec_2.FindSet() then begin
            //                                     repeat
            //                                         //COMPROBACIÓN DE QUE LA CANTIDAD QUE SACAMOS ES DEL ALMACÉN DE CON EL DE MANUFACTURING SETUP (COMPONENTES EN ALMACÉN)
            //                                         //PRIMER PASO --> "Item No.", "Variant Code", "Lot No.", Location
            //                                         InfoLoteAlmacenRec.Get(LotInformationRec_2."Item No.", LotInformationRec_2."Variant Code", LotInformationRec_2."Lot No.", ManufSetup."Componentes en Almacén");
            //                                         auxQty := auxQty + InfoLoteAlmacenRec.Quantity;
            //                                         Cod50000.RegistroDiarioProducto_2(LotInformationRec_2."Item No.", LotInformationRec_2."Variant Code", LotInformationRec_2."Lot No.", InfoLoteAlmacenRec.Quantity, ManufSetup."Componentes en Almacén", false);
            //                                     until LotInformationRec_2.Next() = 0;
            //                                 end;

            //                                 //AJUSTE POSITIVO CON EL LOTE QUE TIENE LA FECHA MÁS RECIENTE
            //                                 LotInformationRec_2.Reset();
            //                                 LotInformationRec_2.SetFilter("Lot No.", '=%1', auxLote);
            //                                 LotInformationRec_2.FindSet();
            //                                 Cod50000.RegistroDiarioProducto_2(LotInformationRec_2."Item No.", LotInformationRec_2."Variant Code", LotInformationRec_2."Lot No.", auxQty, ManufSetup."Componentes en Almacén", true);
            //                                 Message('Cubas unificadas');


            //                             end;
            //                         end;
            //                     end;
            //                 end;
            //             end
            //             else
            //                 Message('Se debe seleccionar más de 1 lote');
            //         end;
            //     end;
            // }
        }

    }
}
