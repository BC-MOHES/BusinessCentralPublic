page 50195 "Cost Structure List"
{

    ApplicationArea = All;
    Caption = 'Cost Structure List';
    PageType = List;
    SourceTable = "Cost Structure Header";
    SourceTableView = sorting("No.") where(Archivada = filter(= false));
    Editable = false;
    CardPageId = "Cost Structure";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.';
                    ApplicationArea = All;
                }
                field("Production Structure Type"; Rec."Production Structure Type")
                {
                    ToolTip = 'Specifies the value of the Production Structure Type field.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                    ApplicationArea = All;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                    ApplicationArea = All;
                }
                field(Version; Version)
                {
                    ApplicationArea = All;
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Copiar estructuras")
            {
                ApplicationArea = All;
                Caption = 'Copy Structure';
                Image = Copy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Filtros: Page "Fecha Retest";
                    VersionOrigen: Code[10];
                    TipoOrigen: Option "Cost","Estimated","Budget";
                    VersionDestino: Code[10];
                    TipoDestino: Option "Cost","Estimated","Budget";

                    CabeceraEstructuraCostesOrigen: Record "Cost Structure Header";
                    LineasEstructuraCostesOrigen: Record "Cost Structure Line";
                    CabeceraEstructuraCostesDestino: Record "Cost Structure Header";
                    LineasEstructuraCostesDestino: Record "Cost Structure Line";
                    LineNo: Integer;
                begin
                    //EJECUTAR PÁGINA PARA PONER FILTRO DE AÑO Y TIPO ORIGEN - AÑO Y TIPO DESTINO
                    //CLAVE PRIMARIA --> TYPE-VERSION-PRODUCTO
                    Filtros.SetVisibilityEstructuraCostes();
                    if Filtros.RunModal() = Action::OK then begin
                        VersionOrigen := Filtros.GetVersionOrigen();
                        TipoOrigen := Filtros.GetTipoOrigen();
                        VersionDestino := Filtros.GetVersionDestino();
                        TipoDestino := Filtros.GetTipoDestino();

                        //FUNCIONALIDAD PARA COPIAR
                        CabeceraEstructuraCostesOrigen.Reset();
                        CabeceraEstructuraCostesOrigen.SetRange("Production Structure Type", TipoOrigen);
                        CabeceraEstructuraCostesOrigen.SetRange(Version, VersionOrigen);
                        if CabeceraEstructuraCostesOrigen.FindSet() then begin
                            repeat
                                //COPIAR CABECERA
                                CabeceraEstructuraCostesDestino.Reset();
                                CabeceraEstructuraCostesDestino.Init();
                                CabeceraEstructuraCostesDestino.TransferFields(CabeceraEstructuraCostesOrigen);
                                CabeceraEstructuraCostesDestino."No." := padstr(format(TipoDestino), 2) + '-' + VersionDestino + '-' + CabeceraEstructuraCostesDestino."Item No.";
                                CabeceraEstructuraCostesDestino.Version := VersionDestino;
                                CabeceraEstructuraCostesDestino."Production Structure Type" := TipoDestino;
                                CabeceraEstructuraCostesDestino."Creation Date" := Today;
                                CabeceraEstructuraCostesDestino.Insert();
                                //COPIAR LÍNEAS
                                LineasEstructuraCostesOrigen.Reset();
                                LineasEstructuraCostesOrigen.SetRange("Document No.", CabeceraEstructuraCostesOrigen."No.");
                                LineasEstructuraCostesOrigen.SetRange("Production Structure Version", VersionOrigen);
                                if LineasEstructuraCostesOrigen.FindSet() then begin
                                    repeat
                                        LineasEstructuraCostesDestino.Reset();
                                        LineasEstructuraCostesDestino.Init();
                                        LineasEstructuraCostesDestino.TransferFields(LineasEstructuraCostesOrigen);
                                        LineasEstructuraCostesDestino."Document No." := CabeceraEstructuraCostesDestino."No.";
                                        LineasEstructuraCostesDestino."Production Structure Version" := CabeceraEstructuraCostesDestino.Version;
                                        LineasEstructuraCostesDestino.Insert();
                                    until LineasEstructuraCostesOrigen.Next() = 0;
                                end;
                            until CabeceraEstructuraCostesOrigen.Next() = 0;
                        end;
                    end;
                end;
            }
        }
    }

    procedure GetSelection(var PSH: record "Production Structure Header M")

    begin
        CurrPage.SETSELECTIONFILTER(PSH);
    end;

}
