/// <summary>
/// Page Entrada Horas Producción (ID 50077).
/// XGG - 13/03/24
/// </summary>
page 50077 "Entrada Horas Producción"
{
    Caption = 'Entrada Horas Producción';
    PageType = Card;
    SourceTable = "Entrada Horas";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                    Editable = false;
                }
                field(Resource; Rec.Resource)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource field.';
                    Editable = false;
                }
                field("Resource Name"; Rec."Resource Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Resource field.';
                    Editable = false;
                }
                field("Date"; Rec."Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.';
                    Editable = true;
                }
                field("Work Center"; Rec."Work Center")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Center field.';
                    TableRelation = "Work Center";


                }
                field(Turno; Turno)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finish time field.';
                    TableRelation = "Work Shift";
                }
                field("Stop Code"; Rec."Stop Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Work Center field.';
                    TableRelation = Stop;

                    trigger OnValidate()
                    begin
                        Rec."Batch No" := '';
                        Rec."Production Order" := '';
                        Rec.Item := '';
                        Rec."Item Description" := '';
                    end;

                }
                field("Batch No"; Rec."Batch No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Batch No field.';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        RFID: Record "Usuarios RFID";
                        OP: Record "Production Order";

                    begin
                        OP.Reset();
                        OP.SetRange(Status, OP.Status::Released);
                        OP.SetRange("Order Structure Type", OP."Order Structure Type"::"Manufacturing Structure");
                        if Page.RunModal(Page::"Released Production Orders", OP) = Action::LookupOK then begin
                            Rec."Batch No" := OP."Lot No.";
                            Rec."Production Order" := OP."No.";
                            Rec.Item := OP."Source No.";
                            Rec."Item Description" := OP.Description;
                            Rec."Stop Code" := '';
                        end;
                    end;

                    trigger OnValidate()
                    var
                        OP: Record "Production Order";
                        Text001: Label 'No lot exists';
                        Text002: Label 'You cannot assign hours to a bottling order.';
                    begin
                        OP.Reset();
                        OP.SetRange("Lot No.", Rec."Batch No");
                        if not OP.FindFirst() then begin
                            Error(Text001);
                        end
                        else begin
                            if OP.FindFirst() then begin
                                OP.CalcFields("Order Structure Type");
                                if OP."Order Structure Type" = OP."Order Structure Type"::"Bottling Structure" then
                                    Error(Text002)
                                else begin
                                    Rec."Batch No" := OP."Lot No.";
                                    Rec."Production Order" := OP."No.";
                                    Rec.Item := OP."Source No.";
                                    Rec."Item Description" := OP.Description;
                                    Rec."Stop Code" := '';
                                end;
                            end;
                        end;
                    end;
                }
                field("Production Order"; Rec."Production Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Production Order field.';
                    Editable = false;
                }
                field(Item; Rec.Item)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item field.';
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item Description field.';
                    Editable = false;
                }
                field("Horas"; Rec."Horas")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Init time field.';

                    trigger OnValidate()
                    var
                        Recurso: Record Resource;
                        EntradaHoras: Record "Entrada Horas";
                        SumaHoras: Decimal;
                        Text001: Label 'You cant do more hours';
                    begin
                        SumaHoras := Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                        Recurso.Reset();
                        //SI SON HORAS PENDIENTES NO TENER EN CUENTA LA CANTIDAD DE HORAS
                        if not Rec.Pending then begin
                            if Recurso.Get(Rec.Resource) then begin
                                EntradaHoras.Reset();
                                EntradaHoras.SetRange(Resource, Rec.Resource);
                                EntradaHoras.SetRange(Date, Rec.Date);
                                EntradaHoras.SetRange(Pending, false);
                                if EntradaHoras.FindSet() then begin
                                    repeat
                                        if Rec."No." <> EntradaHoras."No." then
                                            SumaHoras := SumaHoras + EntradaHoras.Horas + ((EntradaHoras.Minutos / 0.6) / 100);
                                    until EntradaHoras.Next() = 0;
                                end;

                                SumaHoras := round(SumaHoras, 0.01, '<');

                                if SumaHoras > Recurso."Hours day" then
                                    Error(Text001);

                            end;
                        end;
                    end;
                }
                field("Minutos"; Rec."Minutos")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Finish time field.';

                    trigger OnValidate()
                    var
                        Recurso: Record Resource;
                        EntradaHoras: Record "Entrada Horas";
                        SumaHoras: Decimal;
                        Text001: Label 'You cant do more hours';
                    begin
                        SumaHoras := Rec.Horas + ((Rec.Minutos / 0.6) / 100);
                        Recurso.Reset();
                        //SI SON HORAS PENDIENTES NO TENER EN CUENTA LA CANTIDAD DE HORAS
                        if not Rec.Pending then begin
                            if Recurso.Get(Rec.Resource) then begin
                                EntradaHoras.Reset();
                                EntradaHoras.SetRange(Resource, Rec.Resource);
                                EntradaHoras.SetRange(Date, Rec.Date);
                                EntradaHoras.SetRange(Pending, false);
                                if EntradaHoras.FindSet() then begin
                                    repeat
                                        if Rec."No." <> EntradaHoras."No." then
                                            SumaHoras := SumaHoras + EntradaHoras.Horas + ((EntradaHoras.Minutos / 0.6) / 100);
                                    until EntradaHoras.Next() = 0;
                                end;
                                SumaHoras := round(SumaHoras, 0.01, '<');

                                if SumaHoras > Recurso."Hours day" then
                                    Error(Text001);

                            end;
                        end;
                    end;
                }

            }

            group(Líneas)
            {
                part("Lista Entradas Horas"; "Lista Entradas Horas")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = Resource = field(Resource), Date = field(Date);
                    ApplicationArea = All;
                    Editable = false;
                    UpdatePropagation = both;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Registrar")
            {
                ApplicationArea = All;
                Image = Register;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Post';
                Visible = g_BoolNormal;

                trigger OnAction()
                var
                    Text001: Label 'You must assign a shift';
                    Text002: Label 'You must assign a section';
                    Text003: Label 'You must assign a lot number or stop code';
                    Text004: Label 'Do you want to record the set hours?';
                    Text005: Label 'You cannot record an entry of hours if hours have already been registered for that user for the selected date.';

                    RecEntradaHoras: Record "Entrada Horas";
                    EntradaHoras: Page "Entrada Horas Producción";

                    EntradaHorasEliminar: Record "Entrada Horas";
                    SelecEntradaHoras: Record "Entrada Horas";
                begin
                    //COMPROBAR SI PARA ESA FECHA YA HAY REGISTRADAS HORAS Y NO DEJAR AÑADIR -->
                    SelecEntradaHoras.Reset();
                    SelecEntradaHoras.SetRange(Date, Rec.Date);
                    SelecEntradaHoras.SetRange(Resource, Rec.Resource);
                    SelecEntradaHoras.SetRange(Register, true);
                    if SelecEntradaHoras.FindFirst() then
                        Error(Text005);

                    //BORRAR REGISTRO SI NO SE HA PUESTO NI LOTE NI CÓD. PARO
                    if Rec."Batch No" = '' then begin
                        if Rec."Stop Code" = '' then begin
                            Error(Text003);
                        end;
                    end;


                    //PONER QUE SOLO SEA NECESARIO PONE TURNO Y WORK CENTER SI SE HA INFORMADO LOTE - SI HA PUESTO CÓD. DE PARO NO HAY CONTROL.

                    if Rec.Turno = '' then
                        Error(Text001);
                    if Rec."Work Center" = '' then
                        Error(Text002);


                    IF CONFIRM(Text004) THEN begin
                        Rec.Post := true;
                        Rec.Modify();
                        //ENTRAR NUEVO REGISTRO EN LA MISMA SESIÓN
                        RecEntradaHoras.Init();
                        RecEntradaHoras.Resource := Rec.Resource;
                        RecEntradaHoras."Resource Name" := Rec."Resource Name";

                        //CalcularFechaRegistro(FechaRegistro, TurnoRegistro);
                        RecEntradaHoras.Date := Rec.Date;
                        RecEntradaHoras.Turno := Rec.Turno;
                        RecEntradaHoras.Pending := Rec.Pending;

                        RecEntradaHoras.Insert();
                        EntradaHoras.SetNormal();
                        EntradaHoras.SetRecord(RecEntradaHoras);
                        Commit();
                        EntradaHoras.RUNMODAL;
                        CurrPage.Close();

                    end
                    else begin
                        // EntradaHorasEliminar.Reset();
                        // if EntradaHorasEliminar.Get(Rec."No.") then begin
                        //     EntradaHorasEliminar.Delete();
                        //     CurrPage.Close();
                        // end;
                        //CurrPage.Close();
                    end;

                end;
            }
            action("Registrar hora pendiente")
            {
                ApplicationArea = All;
                Image = Register;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Caption = 'Post pending hour';
                Visible = g_BoolPendiente;

                trigger OnAction()
                var
                    Text001: Label 'You must assign a shift';
                    Text002: Label 'You must assign a section';
                    Text003: Label 'You must assign a lot number or stop code';
                    Text004: Label 'Do you want to record the pending hours?';
                    Text005: Label 'You cannot record an entry of hours if hours have already been registered for that user for the selected date.';

                    RecEntradaHoras: Record "Entrada Horas";
                    EntradaHoras: Page "Entrada Horas Producción";

                    EntradaHorasEliminar: Record "Entrada Horas";
                    SelecEntradaHoras: Record "Entrada Horas";
                begin
                    //NO HACE FALTA COMPROBAR SI PARA ESA FECHA YA HAY REGISTRADAS HORAS
                    // SelecEntradaHoras.Reset();
                    // SelecEntradaHoras.SetRange(Date, Rec.Date);
                    // SelecEntradaHoras.SetRange(Resource, Rec.Resource);
                    // SelecEntradaHoras.SetRange(Register, true);
                    // if SelecEntradaHoras.FindFirst() then
                    //     Error(Text005);

                    //BORRAR REGISTRO SI NO SE HA PUESTO NI LOTE NI CÓD. PARO
                    if Rec."Batch No" = '' then begin
                        if Rec."Stop Code" = '' then begin
                            Error(Text003);
                        end;
                    end;


                    //PONER QUE SOLO SEA NECESARIO PONE TURNO Y WORK CENTER SI SE HA INFORMADO LOTE - SI HA PUESTO CÓD. DE PARO NO HAY CONTROL.
                    if Rec."Batch No" <> '' then begin
                        if Rec.Turno = '' then
                            Error(Text001);
                        if Rec."Work Center" = '' then
                            Error(Text002);
                    end;

                    IF CONFIRM(Text004) THEN begin
                        Rec.Pending := true;
                        Rec.Post := true;
                        Rec.Modify();
                        //ENTRAR NUEVO REGISTRO EN LA MISMA SESIÓN
                        RecEntradaHoras.Init();
                        RecEntradaHoras.Resource := Rec.Resource;
                        RecEntradaHoras."Resource Name" := Rec."Resource Name";


                        //CalcularFechaRegistro(FechaRegistro, TurnoRegistro);
                        RecEntradaHoras.Date := Rec.Date;
                        RecEntradaHoras.Turno := Rec.Turno;

                        RecEntradaHoras.Insert();

                        EntradaHoras.SetPendiente();
                        EntradaHoras.SetRecord(RecEntradaHoras);
                        Commit();
                        EntradaHoras.RUNMODAL;
                        CurrPage.Close();

                    end
                    else begin
                        // EntradaHorasEliminar.Reset();
                        // if EntradaHorasEliminar.Get(Rec."No.") then begin
                        //     EntradaHorasEliminar.Delete();
                        //     CurrPage.Close();
                        // end;
                        //CurrPage.Close();
                    end;

                end;
            }
        }
    }

    trigger OnClosePage()
    var
        Text001: Label 'You must assign a shift';
        Text002: Label 'You must assign a section';
        Text003: Label 'Va a cerrar la página de registro de horas.';
        EntradaHorasEliminar: Record "Entrada Horas";
    begin
        if Rec.Post = false then
            Rec.Delete();
    end;

    var
        g_codUsuario: code[50];
        g_BoolPendiente: Boolean;
        g_BoolNormal: Boolean;

    /// <summary>
    /// SetUsuario.
    /// </summary>
    /// <param name="codPrmUsuario">code[50].</param>
    procedure SetUsuario(codPrmUsuario: code[50])
    var
        Recurso: Record Resource;
        WorkShift: Record "Work Shift";
        Text001: Label 'The user with RFID %1 registered as a Person has not been found';
    begin
        // g_codUsuario := codPrmUsuario;
        Recurso.Reset();
        if Recurso.Get(codPrmUsuario) then begin
            Rec.Init();
            Rec.Resource := Recurso."No.";
            Rec."Resource Name" := Recurso.Name;
            Rec.Date := Today;
            WorkShift.Reset();
            if WorkShift.get('TOTAL') then
                Rec.Turno := WorkShift.Code;
            Rec.Insert();
        end
        else
            Error(Text001, codPrmUsuario);
    end;

    procedure SetPendiente()
    begin
        g_BoolPendiente := true;
        g_BoolNormal := false;
    end;

    procedure SetNormal()
    begin
        g_BoolPendiente := false;
        g_BoolNormal := true;
    end;
}
