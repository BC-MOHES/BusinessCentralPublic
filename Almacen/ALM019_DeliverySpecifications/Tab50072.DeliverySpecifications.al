/// <summary>
/// Table Delivery Specifications (ID 50072).
/// </summary>
table 50072 "Delivery Specifications"
{
    Caption = 'Delivery Specifications';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "Spec Number"; Code[10])
        {
            Caption = 'Spec Number';
            DataClassification = ToBeClassified;
        }
        field(20; Customer; Code[20])
        {
            Caption = 'Customer';
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(25; "Cust. Description"; Text[100])
        {
            Caption = 'Cust. Description';
            // DataClassification = ToBeClassified;
            Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD(Customer)));
            TableRelation = Customer.Name WHERE("No." = FIELD(Customer));
        }
        field(40; Item; Code[20])
        {
            Caption = 'Item';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(50; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            //DataClassification = ToBeClassified;
            Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = Lookup(Item.Description WHERE("No." = FIELD(Item)));
            TableRelation = Item.Description WHERE("No." = FIELD(Item));
        }
        field(30; Vendor; Code[20])
        {
            Caption = 'Vendor';
            DataClassification = ToBeClassified;
            TableRelation = Vendor;
        }
        field(35; "Vendor Description"; Text[100])
        {
            Caption = 'Vendor Description';
            //DataClassification = ToBeClassified;
            Editable = false;
            // FieldClass = FlowField;
            // CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD(Vendor)));
            TableRelation = Vendor.Name WHERE("No." = FIELD(Vendor));
        }
        field(60; "Type"; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Customer/Item","Transport/Packaging",Logistics,"Text Module";
        }
        field(70; Finished; Option)
        {
            Caption = 'Finished';
            DataClassification = ToBeClassified;
            OptionMembers = ,MC,MCJ;
        }
        field(80; Pharmacopeia; Option)
        {
            Caption = 'Pharmacopeia';
            DataClassification = ToBeClassified;
            OptionMembers = ,EUR,USP,BP,JP,ND,"in house";
        }
        field(90; Quality; Text[20])
        {
            Caption = 'Quality';
            DataClassification = ToBeClassified;
        }
        field(100; "Quality Filter"; Code[5])
        {
            Caption = 'Quality Filter';
            DataClassification = ToBeClassified;
        }
        field(110; "Sent by"; Code[10])
        {
            Caption = 'Sent by';
            DataClassification = ToBeClassified;
        }
        field(120; "Warehouse Req"; Blob)
        {
            Caption = 'Warehouse Req';
            DataClassification = ToBeClassified;
            Subtype = Memo;
        }
        field(130; "Logistics Req"; Blob)
        {
            Caption = 'Logistics Req';
            DataClassification = ToBeClassified;
            Subtype = Memo;
        }
        field(140; "QC Req"; Blob)
        {
            Caption = 'QC Req';
            DataClassification = ToBeClassified;
            Subtype = Memo;
        }
        field(150; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = ToBeClassified;
        }
        field(160; "Modification Date"; Date)
        {
            Caption = 'Modification Date';
            DataClassification = ToBeClassified;
        }
        field(170; "Last User"; Text[30])
        {
            Caption = 'Last User';
            DataClassification = ToBeClassified;
        }
        field(180; Package; Code[20])
        {
            Caption = 'Package';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de envase".Código WHERE(Clase = FILTER(Package));
        }
        field(190; "Package Description"; Text[100])
        {
            Caption = 'Package Description';
            //DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            // CalcFormula = Lookup("Tipos de envase"."Descripción" WHERE("Código" = FIELD(Package)));
            TableRelation = "Tipos de Envase"."Descripción" where("Código" = field(Package));
        }
        field(200; Pallet; Code[20])
        {
            Caption = 'Pallet';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de envase".Código WHERE(Clase = FILTER(Pallet));
        }
        field(210; "Pallet Description"; Text[100])
        {
            Caption = 'Pallet Description';
            //DataClassification = ToBeClassified;
            // FieldClass = FlowField;
            // CalcFormula = Lookup("Tipos de envase"."Descripción" WHERE("Código" = FIELD(Pallet)));
            TableRelation = "Tipos de envase"."Descripción" WHERE(Clase = FILTER(Pallet));
        }
        field(220; Country; Code[10])
        {
            Caption = 'Country';
            DataClassification = ToBeClassified;
            TableRelation = "Country/Region";
        }
    }
    keys
    {
        key(PK; "Spec Number")
        {
            Clustered = true;
        }
    }

}
