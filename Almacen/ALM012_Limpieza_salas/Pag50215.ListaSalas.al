page 50215 "Lista Salas"
{
    ApplicationArea = All;
    Caption = 'Lista Salas';
    PageType = List;
    SourceTable = Salas;
    UsageCategory = Administration;
    //CardPageId = "Ficha Salas";
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Sala; Rec.Sala)
                {
                    ToolTip = 'Id de la Sala.';
                    ApplicationArea = All;
                }
                field(Empresa; Rec.Empresa)
                {
                    ToolTip = 'Empresa en la que está la sala.';
                    ApplicationArea = All;
                }
                field("Descripción"; Rec."Descripción")
                {
                    ToolTip = 'Descripción de la Sala.';
                    ApplicationArea = All;
                }
                field("Último producto"; Rec."Último producto")
                {
                    ToolTip = 'Último producto limpiado en la sala.';
                    ApplicationArea = All;
                }
                field("Último producto descripción"; Rec."Último producto descripción")
                {
                    ToolTip = 'Descripción del último producto limpiado en la sala.';
                    ApplicationArea = All;
                }
                field("Último Lote"; Rec."Último Lote")
                {
                    ToolTip = 'Último Lote de producto limpiado en la sala.';
                    ApplicationArea = All;
                }
                field(Estado; Estado)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    /* 
        actions
        {
            area(Processing)
            {
                action("Comprobar Salas Que Se han De Limpiar")
                {
                    ApplicationArea = All;
                    Caption = 'Sirve para comprobar que salas se han de limpiar pues han pasado 72 horas sin que las hallan limpiado.';

                    trigger OnAction()
                    var
                        regRegistroLimpieza: Record "Registro Limpieza";
                        regSala: Record "Salas";
                        txtTextoMensaje: text;
                    begin
                        if Confirm('Esta seguro?', false) then begin
                            regSala.Reset();
                            if regSala.FindSet() then begin  //si hay datos...empezamos el bucle.... CURRENTDATATIME
                                repeat
                                // ahora hacemos un bucle para cada sala definida en la base de datos
                                    regRegistroLimpieza.Reset();
                                    regRegistroLimpieza.SetFilter(Fecha, '<>%1', 0D); //0D es una fecha nula , blanco de una fecha
                                    regRegistroLimpieza.SetFilter(Sala, '=%1', regSala.Sala);

                                until regSala.Next() = 0;
                            end
                            else begin
                                Message('No hay salas que procesar.');
                            end;
                        end; //End del Confirm
                    end; //End del begin trigger
                }
            }
        } */

}
