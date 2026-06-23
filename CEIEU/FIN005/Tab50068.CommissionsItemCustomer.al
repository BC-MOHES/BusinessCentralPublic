table 50068 "Commissions Item/Customer"
{
    //Q17181 FIN005
    Caption = 'CommissionsItemCustomer';
    DataClassification = ToBeClassified;
    DataPerCompany = false;
    LookupPageId = "Commissions Customer/Item";
    DrillDownPageId = "Commissions Customer/Item";

    fields
    {
        field(1; "Salesperson Code"; Code[10])
        {
            Caption = 'Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
            NotBlank = true;
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(3; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(5; "% Commission"; Decimal)
        {
            Caption = '% Commission';
            DataClassification = ToBeClassified;
            MinValue = 0;
            MaxValue = 100;
        }
        field(6; "Salesperson Name"; Text[50])
        {
            Caption = 'Salesperson Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Salesperson/Purchaser".Name where(Code = field("Salesperson Code")));
        }
        field(7; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
        }
        field(8; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
        }
    }
    keys
    {
        key(PK; "Salesperson Code", "Item No.", "Customer No.")
        {
            Clustered = true;
        }
    }
}
