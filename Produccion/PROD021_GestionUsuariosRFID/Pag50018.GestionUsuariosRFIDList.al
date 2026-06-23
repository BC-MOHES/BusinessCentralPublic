/// <summary>
/// Page Gestion Usuarios RFID List (ID 50018).
/// </summary>
page 50018 "Gestion Usuarios RFID List"
{
    Caption = 'Users RFID List';
    PageType = List;
    SourceTable = "Usuarios RFID";
    CardPageId = GestionUsuariosRFID_Card;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Identification Code"; Rec."Identification Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Read RFID Key or RFID Card';
                    Caption = 'RFID Code';
                }
                field(User; Rec.User)
                {
                    Caption = 'BC User ID';
                    ApplicationArea = All;
                    ToolTip = 'Select Windows User ID';
                }
                field("Windows Name"; Rec."Windows Name")
                {
                    Caption = 'BC Windows User';
                    ApplicationArea = All;
                    ToolTip = 'See if Windows ID is correct and if not please chanage User';
                }
                field("User Name"; Rec."User Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Introduce user name to';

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
                field("Apto/a Reimprimir Etiquetas"; "Apto/a Reimprimir Etiquetas")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}
