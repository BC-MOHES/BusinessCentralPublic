page 50288 "Solicitar RFID"
{
    // 248 01.09.20 VCC: Pantalla solicitar cantidad.

    PageType = StandardDialog;
    SourceTable = 2000000026;

    layout
    {
        area(content)
        {
            field("RFID:"; g_ID)
            {
                ApplicationArea = All;

                trigger OnLookup(var Text: Text): Boolean
                var
                    RFID: Record "Usuarios RFID";
                begin
                    RFID.Reset();
                    if Page.RunModal(Page::"Gestion Usuarios RFID List", RFID) = Action::LookupOK then begin
                        g_ID := RFID."Identification Code";
                        g_FullName := RFID."Full Name";
                        g_Dept := RFID."User Group";
                    end
                    else begin
                        g_ID := RFID."Identification Code";
                        g_FullName := RFID."Full Name";
                        g_Dept := RFID."User Group";
                    end;
                end;
            }

        }
    }

    actions
    {
    }

    var
        g_txtObservaciones: Text;
        g_ID: Code[30];
        g_FullName: Text[80];
        g_Dept: Code[50];


    procedure GetID(): Code[30]
    begin
        EXIT(g_ID);
    end;

    procedure GetFullName(): Text[80]
    begin
        EXIT(g_FullName);
    end;

    procedure GetDept(): Code[50];
    begin
        EXIT(g_Dept);
    end;


}

