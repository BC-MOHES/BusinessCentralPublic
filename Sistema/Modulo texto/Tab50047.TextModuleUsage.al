// table 50047 "TextModuleUsage"
// {
//     Caption = 'TextModuleUsage';
//     DataClassification = ToBeClassified;

//     fields
//     {
//         field(1; "Table Name"; Enum "Extended Text Table Name")
//         {
//             Caption = 'Table Name';
//         }
//         field(2; "No."; Code[20])
//         {
//             Caption = 'No.';
//             TableRelation = IF ("Table Name" = CONST("Standard Text")) "Standard Text"
//             ELSE
//             IF ("Table Name" = CONST("G/L Account")) "G/L Account"
//             ELSE
//             IF ("Table Name" = CONST(Item)) Item
//             ELSE
//             IF ("Table Name" = CONST(Resource)) Resource;
//         }
//         field(3; "Language Code"; Code[10])
//         {
//             Caption = 'Language Code';
//             TableRelation = Language;

//         }
//         field(4; "Text No."; Integer)
//         {
//             Caption = 'Text No.';
//             Editable = false;
//         }
//         field(5; "Use for Type"; Option)
//         {
//             Caption = 'Use for Type';
//             OptionMembers = Customer,Vendor,"Customers with Country Code","Vendors with Country Code","Customers (Field Filter)","Vendors (Field Filter)";
//             DataClassification = ToBeClassified;

//         }
//         field(6; "Use for Code"; Code[20])
//         {
//             Caption = 'Use for Code';
//             DataClassification = ToBeClassified;
//             TableRelation = IF ("Use for Type" = CONST(Customer)) Customer."No." ELSE
//             IF ("Use for Type" = CONST(Vendor)) Vendor."No." ELSE
//             IF ("Use for Type" = CONST("Customers with Country Code")) "Country/Region".Code ELSE
//             IF ("Use for Type" = CONST("Vendors with Country Code")) "Country/Region".Code;
//         }
//         field(7; Name; Text[50])
//         {
//             Caption = 'Name';
//             Editable = false;
//             DataClassification = ToBeClassified;
//         }
//         field(8; "Field Filter No."; Integer)
//         {
//             Caption = 'Field Filter No.';
//             BlankZero = true;
//             DataClassification = ToBeClassified;
//         }
//         field(9; "Field Filter Term"; Text[250])
//         {
//             Caption = 'Field Filter Term';
//             DataClassification = ToBeClassified;
//         }
//         field(10; Code1; Code[20])
//         {
//             Caption = 'Code1';
//             DataClassification = ToBeClassified;
//         }
//         field(11; Code2; Code[20])
//         {
//             Caption = 'Code2';
//             DataClassification = ToBeClassified;
//         }
//         field(12; Code3; Code[20])
//         {
//             Caption = 'Code3';
//             DataClassification = ToBeClassified;
//         }
//         field(13; code4; Code[20])
//         {
//             Caption = 'code4';
//             DataClassification = ToBeClassified;
//         }
//     }
//     keys
//     {
//         key(PK; "Table Name", "No.", "Language Code", "Text No.")
//         {
//             Clustered = true;
//         }
//     }
// }
