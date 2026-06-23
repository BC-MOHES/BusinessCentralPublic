/// <summary>
/// Table Entrada Horas (ID 50057).
/// XGG - 13/03/24
/// Nueva tabla para la entrada de horas para operarios
/// </summary>
table 50057 "Entrada Horas"
{
    Caption = 'Entrada Horas';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "No."; Integer)
        {
            Caption = 'No.';
            AutoIncrement = true;
        }
        field(20; Resource; Code[50])
        {
            Caption = 'Resource';
        }
        field(25; "Resource Name"; Text[100])
        {
            Caption = 'Resource Name';
        }
        field(30; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(40; "Work Center"; Code[20])
        {
            Caption = 'Work Center';
            TableRelation = "Work Center";
        }
        field(45; "Stop Code"; Code[20])
        {
            Caption = 'Stop Code';
        }
        field(50; "Batch No"; Code[20])
        {
            Caption = 'Batch No';
        }
        field(60; "Production Order"; Code[20])
        {
            Caption = 'Production Order';
        }
        field(70; Item; Code[20])
        {
            Caption = 'Item';
            TableRelation = Item;
        }
        field(80; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }
        field(90; "Horas"; Integer)
        {
            Caption = 'Hours';
        }
        field(100; "Minutos"; Integer)
        {
            Caption = 'Minutes';
        }
        field(115; "Turno"; Code[20])
        {
            Caption = 'Work Shift';
            TableRelation = "Work Shift";
        }
        field(110; Verified; Boolean)
        {
            Caption = 'Verified';
        }
        field(120; Register; Boolean)
        {
            Caption = 'Register';
        }
        field(130; "Register Date"; Date)
        {
            Caption = 'Register Date';
        }
        field(140; "User Register"; Code[20])
        {
            Caption = 'User Register';
        }
        field(150; "Verify Date"; Date)
        {
            Caption = 'Verify Date';
        }
        field(160; "User Verify"; Code[80])
        {
            Caption = 'User Verify';
        }
        field(170; "Post"; Boolean)
        {
            Caption = 'Post';
        }
        field(180; "Pending"; Boolean)
        {
            Caption = 'Pending';
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }


}
