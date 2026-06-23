/// <summary>
/// Table Tipo  Producto (ID 50000).
/// </summary>
table 50000 "Tipo  Producto"
{
    Caption = 'Tipo Producto';
    DataClassification = ToBeClassified;
    DrillDownPageId = "Tipo Producto";
    LookupPageId = "Tipo Producto";
    DataPerCompany = false;

    fields
    {
        field(10; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
        }
        field(11; "Item Description"; Text[100])
        {
            // ObsoleteState = Removed;
            // ObsoleteReason = 'This functionality will be replaced';
            // ObsoleteTag = '19.0';
            Caption = 'Item Description';
            // FieldClass = FlowField;
            // CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            TableRelation = Item.Description where("No." = field("Item No."));
        }
        field(12; "Item Description New"; Text[100])
        {
            Caption = 'Item Description';
            DataClassification = ToBeClassified;
        }
        field(20; "Item Type"; Text[20])
        {
            Caption = 'Item Type';
            DataClassification = ToBeClassified;
        }
        field(30; Comment; Text[50])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
        }
        field(40; "Código Cliente"; Code[20])
        {
            Caption = 'Client Code';
            DataClassification = ToBeClassified;
            TableRelation = Customer."No.";
        }
        field(41; "Descripción Cliente"; Text[100])
        {
            // ObsoleteState = Removed;
            // ObsoleteReason = 'This functionality will be replaced';
            // ObsoleteTag = '19.0';
            Caption = 'Client Description';
            // // FieldClass = FlowField;
            // // CalcFormula = lookup(Customer.Name where("No." = field("Código Cliente")));
            TableRelation = Customer.Name where("No." = field("Código Cliente"));
        }
        field(42; "Descripción Cliente New"; Text[100])
        {
            Caption = 'Client Description';
            DataClassification = ToBeClassified;
        }
        field(50; Planta; Text[30])
        {
            Caption = 'Planta';
            DataClassification = ToBeClassified;
        }
        field(60; Quality; Text[30])
        {
            Caption = 'Quality';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Item No.", "Item Type", Planta)
        {
            Clustered = true;
        }
        key(PK2; "Item Type")
        {

        }
        key(PK3; "Item No.", "Código Cliente", Planta)
        {

        }
    }





}