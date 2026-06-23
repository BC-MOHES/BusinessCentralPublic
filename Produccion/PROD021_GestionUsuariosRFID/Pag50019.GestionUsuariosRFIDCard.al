/// <summary>
/// Page GestionUsuariosRFID_Card (ID 50019).
/// </summary>
page 50019 "GestionUsuariosRFID_Card"
{
    Caption = 'User RFID';
    PageType = Card;
    SourceTable = "Usuarios RFID";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Identification Code"; Rec."Identification Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Read RFID Key or RFID Card';
                    Caption = 'RFID Code';
                }
                field(User; Rec.User)
                {
                    ApplicationArea = All;
                    ToolTip = 'Select Windows User ID';
                }
                field("Windows Name"; Rec."Windows Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'See if Windows ID is correct and if not please chanage User';
                }
                field("User Name"; Rec."User Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Introduce user name to';

                    // trigger OnValidate()
                    // begin
                    //     ValidateWindowsUserName();
                    // end;
                }
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Introduce full user name';
                }
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                    ToolTip = 'Select company of the user';
                }
                field("Other Company"; Rec."Other Company")
                {
                    ApplicationArea = All;
                    ToolTip = 'Introduce the name of external company if the user not works in our Company';
                }
                field("User Group"; Rec."User Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies user group in BC';
                }
                field("User Group Name"; Rec."User Group Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'User Group Name Description';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies User Status Enabled or Disabled';
                    Editable = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'This field is automatically when we create the new register';
                }
                field("Modification Date"; Rec."Modification Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'This field is automatically when we modify the new register';
                }
                field("User Level"; "User Level")
                {
                    ApplicationArea = All;
                    ToolTip = 'Select user level to manage applications';
                }
                field("Production Validation"; Rec."Production Validation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Select if this user have permissions to validate production Pickings for init manufacturing OP';
                }
                field("Apto/a Limpieza"; "Apto/a Limpieza")
                {
                    ApplicationArea = All;
                }
                field("Apto/a Validar Limpieza"; "Apto/a Validar Limpieza")
                {
                    ApplicationArea = All;
                }
                //-->INTERNA007
                field("Apto/a Estructuras Producción"; "Apto/a Estructuras Producción")
                {
                    ApplicationArea = All;
                }
                //<--INTERNA007
                field("Apto/a Entrada Horas"; "Apto/a Entrada Horas")
                {
                    ApplicationArea = All;
                }
                field("Apto/a Cambio Calendario"; "Apto/a Cambio Calendario")
                {
                    ApplicationArea = All;
                }
                field("Apto/a Reimprimir Etiquetas"; "Apto/a Reimprimir Etiquetas")
                {
                    ApplicationArea = All;
                }

            }
        }

    }
    Actions
    {
        area(Processing)
        {
            action("RFID User Disable")
            {
                ApplicationArea = All;
                Caption = 'Disable', comment = 'Dissable RFID User"';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Users;

                trigger OnAction()
                begin
                    Status := Status::Disabled;
                end;
            }
            action("RFID User Enable")
            {
                ApplicationArea = All;
                Caption = 'Enable', comment = 'Enable RFID User"';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Users;

                trigger OnAction()
                begin
                    Status := Status::Enabled;
                end;
            }
        }
    }



    local procedure ValidateWindowsUserName()
    var
        UserSID: Text;
        Text001: Label 'The account %1 is not a valid Windows account.';
        IdentityManagement: Codeunit "Identity Management";
    begin

        UserSID := Sid("User Name");
        "User Name" := IdentityManagement.UserName(UserSID);
        if "User Name" = '' then
            Error(Text001, "User Name");

        "User Name" := UpperCase("User Name");

    end;
}
