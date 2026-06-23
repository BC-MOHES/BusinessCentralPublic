/// <summary>
/// Page Lin. Propuestas Compra (ID 50164).
/// </summary>
page 50051 "Lin. solicitud aprobación QA"

{

    Caption = 'QA approval request lines';
    PageType = ListPart;
    SourceTable = "Lin. solicitud aprobación QA";
    AutoSplitKey = true;

    layout
    {

        area(content)
        {
            repeater(General)
            {
                field(No; Rec.No)
                {
                    ToolTip = 'Specifies the value of the No field';
                    ApplicationArea = All;
                    Visible = false;
                    editable = false;
                }
                field("Nº línea"; Rec."Nº línea")
                {
                    ToolTip = 'Specifies the value of the Nº línea field';
                    ApplicationArea = All;
                    editable = false;
                }
                field("Type Line"; Rec."Type Line")
                {
                    ToolTip = 'Specifies the value of the Type Line field';
                    ApplicationArea = All;
                    //editable = g_blnEditable;

                }
                field(OP; Rec.OP)
                {
                    ToolTip = 'Specifies the value of the Item field';
                    ApplicationArea = All;
                    Visible = BoolOP;
                    //editable = g_blnEditable;
                }
                field("OP Lot"; "OP Lot")
                {
                    ApplicationArea = All;
                    Visible = BoolEliminacion;
                }

                field(OPLine; OPLine)
                {
                    ToolTip = 'Specifies the value of the OP Line field';
                    ApplicationArea = All;
                    Visible = BoolOP;
                }
                field("Production Structure"; "Production Structure")
                {
                    ApplicationArea = All;
                    Visible = BoolStructure;
                }
                field("Destroy Order No."; "Destroy Order No.")
                {
                    ApplicationArea = All;
                    Visible = BoolDestroy;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field';
                    ApplicationArea = All;
                    //editable = g_blnEditable;
                    Visible = BoolCampos;
                }
                field("Motivo de eliminación"; "Motivo de eliminación")
                {
                    ApplicationArea = All;
                    Visible = BoolEliminacion;
                }
                field(Version; Version)
                {
                    ApplicationArea = All;
                    Visible = BoolVersion;
                }

                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field';
                    ApplicationArea = All;
                    Visible = Boolqty;
                    //editable = g_blnEditable;
                }

                field(Observaciones; Rec.Observaciones)
                {
                    ToolTip = 'Specifies the value of the Observaciones field';
                    ApplicationArea = All;
                    Visible = BoolCampos;

                    //editable = g_blnEditable;
                }
                field(Converted; Rec.Converted)
                {
                    ToolTip = 'Specifies the value of the Converted field';
                    ApplicationArea = All;
                    Visible = BoolCampos;
                    //editable = g_blnEditable;
                }

                field(Confirmado; Rec.Confirmado)
                {
                    ToolTip = 'Specifies the value of the Confirmado field';
                    ApplicationArea = All;
                    Visible = BoolCampos;
                    //editable = g_blnEditable;
                }
                field("Clasificación"; "Clasificación")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(ORIGREC; ORIGREC)
                {
                    ApplicationArea = All;
                    Visible = BoolLIMS;
                }
                field(MATCODE; MATCODE)
                {
                    ApplicationArea = All;
                    Visible = BoolLIMS;
                }
                field(MATNAME; MATNAME)
                {
                    ApplicationArea = All;
                    Visible = BoolLIMS;
                }
                field(BATCHNO; BATCHNO)
                {
                    ApplicationArea = All;
                    Visible = BoolLIMS;
                }
                field(PAGE_N; PAGE_N)
                {
                    ApplicationArea = All;
                    Visible = BoolLIMS;
                }
                field(MotivoReimpresion; MotivoReimpresion)
                {
                    Caption = 'Reason for reprint';
                    ApplicationArea = All;
                    Visible = BoolLIMS;
                }
                field(NPesada; NPesada)
                {
                    ApplicationArea = All;
                    Visible = BoolPesadas;
                }
                field("Peso Neto"; "Peso Neto")
                {
                    ApplicationArea = All;
                    Visible = BoolPesadas;
                }
                field(Sala; Sala)
                {
                    ApplicationArea = All;
                    Visible = BoolLimpieza;
                }
                field("Frecuencia Limpieza"; "Frecuencia Limpieza")
                {
                    ApplicationArea = All;
                    Visible = BoolLimpieza;
                }
                field("Fecha Ultima Limpieza"; "Fecha Ultima Limpieza")
                {
                    ApplicationArea = All;
                    Visible = BoolLimpieza;
                }
                field(Elemento; Elemento)
                {
                    ApplicationArea = All;
                    Visible = BoolLimpieza;
                }

            }
        }
    }
    //ACCIONES(BOTONES)
    actions
    {
        area(Processing)
        {
            action("Traspasar a diario")
            {
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                Image = TransferToLines;
                Visible = BoolLineas;
                Caption = 'Transfer daily';

                trigger OnAction();
                begin
                    TraspasarDiarioProduccion;
                end;
            }
        }
    }

    var
        g_blnEditable: Boolean;
        BoolOP: Boolean;
        BoolStructure: Boolean;
        BoolVersion: Boolean;
        BoolDestroy: Boolean;
        Boolqty: Boolean;
        BoolEliminacion: Boolean;
        BoolLineas: Boolean;
        BoolLIMS: Boolean;
        BoolCampos: Boolean;
        BoolPesadas: Boolean;
        BoolLimpieza: Boolean;
        MATCODE: Text[30];
        MATNAME: Text[250];
        BATCHNO: Text[25];
        PAGE_N: Text[100];
        MotivoReimpresion: Text;

    trigger OnAfterGetRecord();
    var
        CabSolicitud: Record "Cab. solicitud aprobación QA";
        ReprintLIMS: Record BARTENDER_REQUESTS_ITEMS;
    BEGIN
        IF (CabSolicitud.Status = CabSolicitud.Status::Rechazado) OR (CabSolicitud.Status = CabSolicitud.Status::Lanzado) THEN
            g_blnEditable := FALSE
        ELSE
            g_blnEditable := TRUE;
        if Rec."Type Line" = Rec."Type Line"::"Production Structure" then begin
            BoolOP := false;
            BoolStructure := true;
            BoolVersion := false;
            BoolDestroy := false;
            Boolqty := false;
            BoolEliminacion := false;
            BoolLineas := false;
            BoolLIMS := false;
            BoolCampos := true;
            BoolPesadas := false;
            BoolLimpieza := false;
        end
        else begin
            if Rec."Type Line" = Rec."Type Line"::"OP From Version" then begin
                BoolOP := false;
                BoolStructure := true;
                BoolVersion := true;
                BoolDestroy := false;
                BoolEliminacion := false;
                Boolqty := false;
                BoolLineas := false;
                BoolLIMS := false;
                BoolCampos := true;
                BoolPesadas := false;
                BoolLimpieza := false;
            end
            else begin
                if Rec."Type Line" = Rec."Type Line"::"Destroy Order" then begin
                    BoolOP := false;
                    BoolStructure := false;
                    BoolVersion := false;
                    BoolDestroy := true;
                    Boolqty := true;
                    BoolEliminacion := false;
                    BoolLineas := false;
                    BoolLIMS := false;
                    BoolCampos := true;
                    BoolPesadas := false;
                    BoolLimpieza := false;
                end
                else begin
                    if Rec."Type Line" = Rec."Type Line"::"Delete OP" then begin
                        BoolOP := true;
                        BoolStructure := false;
                        BoolVersion := false;
                        BoolDestroy := false;
                        Boolqty := false;
                        BoolEliminacion := true;
                        BoolLineas := false;
                        BoolLIMS := false;
                        BoolCampos := true;
                        BoolPesadas := false;
                        BoolLimpieza := false;

                    end
                    else begin
                        if Rec."Type Line" = Rec."Type Line"::"Reprint LIMS" then begin
                            BoolOP := false;
                            BoolStructure := false;
                            BoolVersion := false;
                            BoolDestroy := false;
                            Boolqty := false;
                            BoolEliminacion := false;
                            BoolLineas := false;
                            BoolLIMS := true;
                            BoolCampos := false;
                            BoolPesadas := false;
                            BoolLimpieza := false;
                            //CALCULAR CAMPOS DE LA REIMPRESIÓN DE ETIQUETAS DE LIMS
                            ReprintLIMS.Reset();
                            ReprintLIMS.SetRange(ORIGREC, Rec."Nº línea");
                            if ReprintLIMS.FindFirst() then begin
                                MATCODE := ReprintLIMS.MATCODE;
                                MATNAME := ReprintLIMS.MATNAME;
                                BATCHNO := ReprintLIMS.BATCHNO;
                                PAGE_N := ReprintLIMS.PAGE_N;
                                MotivoReimpresion := Rec.Observaciones;
                            end;

                        end
                        else begin
                            if Rec."Type Line" = Rec."Type Line"::"Change Pesada" then begin
                                BoolOP := true;
                                BoolStructure := false;
                                BoolVersion := false;
                                BoolDestroy := false;
                                Boolqty := false;
                                BoolEliminacion := false;
                                BoolLineas := false;
                                BoolLIMS := false;
                                BoolCampos := false;
                                BoolPesadas := true;
                                BoolLimpieza := false;
                            end
                            else begin
                                if Rec."Type Line" = Rec."Type Line"::"Change Calendar" then begin
                                    BoolOP := false;
                                    BoolStructure := false;
                                    BoolVersion := false;
                                    BoolDestroy := false;
                                    Boolqty := false;
                                    BoolEliminacion := false;
                                    BoolLineas := false;
                                    BoolLIMS := false;
                                    BoolCampos := false;
                                    BoolPesadas := false;
                                    BoolLimpieza := true;
                                end
                                else begin
                                    BoolOP := true;
                                    BoolStructure := false;
                                    BoolVersion := false;
                                    BoolDestroy := false;
                                    Boolqty := false;
                                    BoolEliminacion := false;
                                    BoolLineas := false;
                                    BoolLIMS := false;
                                    BoolCampos := true;
                                    BoolPesadas := false;
                                    BoolLimpieza := true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

        end;


    END;

    LOCAL procedure TraspasarDiarioProduccion()
    var
        CabSolicitud: record "Cab. solicitud aprobación QA";
        LinSolicitud: record "Lin. solicitud aprobación QA";
        ProdOrderLine: record "Prod. Order Line";
        ProdOrder: record "Production Order";
        ProductionJrnlMgt: codeunit 5510;
    BEGIN

        CurrPage.SETSELECTIONFILTER(LinSolicitud);

        IF LinSolicitud.FINDFIRST THEN BEGIN
            CabSolicitud.GET(No);
            CabSolicitud.TESTFIELD(Status, CabSolicitud.Status::Aprobado);
            REPEAT
                LinSolicitud.TESTFIELD(Converted, FALSE);
            UNTIL LinSolicitud.NEXT = 0;
        END;

        ProdOrderLine.get(ProdOrderLine.Status::Released, LinSolicitud.OP, LinSolicitud.OPLine);
        ProdOrderLine."Cantidad aprobada" := -LinSolicitud.Quantity;
        ProdOrderLine.Modify();

        ProdOrder.GET(ProdOrder.Status::Released, LinSolicitud.OP);

        CLEAR(ProductionJrnlMgt);
        ProductionJrnlMgt.Handling(ProdOrder, LinSolicitud.OPLine);

        commit;

        CabSolicitud.GET(No);
        CabSolicitud.Converted := TRUE;
        CabSolicitud.Status := CabSolicitud.Status::Finalizado;
        CabSolicitud.MODIFY;

    END;


}
