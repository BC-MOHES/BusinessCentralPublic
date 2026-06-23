table 50070 "Item Vendor Moehs"
{
    Caption = 'Item Vendor Moehs';
    LookupPageID = "Item Vendor Moehs Catalog";
    DataPerCompany = false;
    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;
        }
        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                Vend.Get("Vendor No.");
                "Lead Time Calculation" := Vend."Lead Time Calculation";
                calcfields("Vendor Name");
            end;
        }
        field(6; "Lead Time Calculation"; DateFormula)
        {
            Caption = 'Lead Time Calculation';

            trigger OnValidate()
            begin
                LeadTimeMgt.CheckLeadTimeIsNotNegative("Lead Time Calculation");
            end;
        }
        field(7; "Vendor Item No."; Text[50])
        {
            Caption = 'Vendor Item No.';
        }
        field(5700; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code WHERE("Item No." = FIELD("Item No."));
        }
        field(50000; "Manufacturer Code"; Code[20])
        {
            Caption = 'Manufacturer Code';
            DataClassification = ToBeClassified;
            TableRelation = "Manufacturer Moehs";
            NotBlank = true;
            trigger OnValidate()
            begin
                calcfields("Manufacturer Name");
            end;
        }
        field(50001; "Manufacturer Name"; Text[50])
        {
            Caption = 'Manufacturer Name';
            FieldClass = FlowField;
            CalcFormula = Lookup("Manufacturer Moehs".Name WHERE(Code = FIELD("Manufacturer Code")));
        }
        field(50002; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            FieldClass = FlowField;
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            ;
        }
        field(50005; "Manufacturer Status"; Option)
        {
            Caption = 'Manufacturer Estado';
            DataClassification = ToBeClassified;
            OptionMembers = ,"Fabricante Aprobado","En Homologación",Bloqueado,Rechazado,"Muestras I+D";
        }


        field(50010; "Max. Quantity"; Decimal)
        {
            Caption = 'Max. Quantity';
            DataClassification = ToBeClassified;
        }
        field(50020; Approved; Boolean)
        {
            Caption = 'Approved';
            DataClassification = ToBeClassified;
        }
        //ALM016 -
        field(50021; "Sampling Rules"; Code[20])
        {
            Caption = 'Sampling Rules';
            DataClassification = ToBeClassified;
            TableRelation = "Sampling Rules";
        }
        //ALM016 +
        field(50022; "Address"; Text[100])
        {
            Caption = 'Vendor Address';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Address where("No." = field("Vendor No.")));
        }
        field(50023; "City"; Text[30])
        {
            Caption = 'Vendor City';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.city where("No." = field("Vendor No.")));
        }
        field(50024; "Criticidad"; Option)
        {
            Caption = 'Criticidad';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = lookup(Item.Criticidad where("No." = field("Item No.")));
            OptionMembers = " ","Crítico","No Crítico","No Crítico Evaluable";
        }
        field(50025; "Manufacturer Address"; Text[100])
        {
            Caption = 'Manufacturer Address';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Manufacturer Moehs".Address where(Code = field("Manufacturer Code")));
        }
        field(50026; "Manufacturer City"; Text[30])
        {
            Caption = 'Manufacturer City';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup("Manufacturer Moehs".City where(Code = field("Manufacturer Code")));
        }
        field(50027; "Clasificacion regulatoria"; Option)
        {
            Caption = 'Clasificación regulatoria';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = lookup(Item."Clasificacion regulatoria" where("No." = field("Item No.")));
            OptionMembers = " ","SM","INT","RM","N/A";
        }

    }

    keys
    {
        key(Key1; "Vendor No.", "Item No.", "Variant Code", "Manufacturer Code")
        {

        }
        key(Key2; "Item No.", "Variant Code", "Vendor No.")
        {
        }
        key(Key3; "Vendor No.", "Vendor Item No.")
        {
        }
        key(Key4; "Vendor No.", "Item No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Vendor No.", "Item No.", "Variant Code")
        {
        }
    }

    var
        Vend: Record Vendor;
        LeadTimeMgt: Codeunit "Lead-Time Management";
        ItemReferencemgt: Codeunit "Item Reference Management";

    trigger OnInsert()
    begin
        //VCC: no se puede insertar en esta tabla porque la clave no coincide.
        //InsertItemTable99();
    end;

    procedure InsertItemTable99()
    var
        RecVendor: Record "Item Vendor";
    begin
        RecVendor.Init();
        RecVendor."Item No." := Rec."Item No.";
        RecVendor."Lead Time Calculation" := Rec."Lead Time Calculation";
        RecVendor."Manufacturer Code" := Rec."Manufacturer Code";
        RecVendor."Manufacturer Name" := Rec."Manufacturer Name";
        RecVendor."Manufacturer Status" := Rec."Manufacturer Status";
        RecVendor."Max. Quantity" := Rec."Max. Quantity";
        RecVendor."Variant Code" := Rec."Variant Code";
        RecVendor."Vendor Item No." := Rec."Vendor Item No.";
        RecVendor."Vendor Name" := Rec."Vendor Name";
        RecVendor."Vendor No." := Rec."Vendor No.";

        if RecVendor.Insert(true) then
            RecVendor.Modify();

    end;
}