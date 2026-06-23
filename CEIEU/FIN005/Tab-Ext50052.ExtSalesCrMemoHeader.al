tableextension 50052 ExtSalesCrMemoHeader extends "Sales Cr.Memo Header"
{
    fields
    {
        field(50021; "Población Incoterm"; Code[10])
        {
            Caption = 'Incoterm Population';
            DataClassification = ToBeClassified;
            TableRelation = "Población Incoterm"."City Code";
        }
        field(50040; "Customer Ends"; Code[20])
        {
            Caption = 'Customer Ends';
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(50096; "Ref. Externa"; Text[60])
        {
            Caption = 'External Ref.';
            DataClassification = ToBeClassified;
        }
        field(50097; "Factura Simplificada Id. Dest."; Boolean)
        {
            Caption = 'Simplified invoice Id. Dest.';
            DataClassification = ToBeClassified;
        }
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
            TableRelation = "Area Manager".Code;
        }

        //+Q17181 FIN005
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Cr.Memo Line"."Amount Com. Salesperson" where("Document No." = field("No.")));
        }
        field(58005; "2nd Salesperson Code"; Code[10])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58006; "Amount Com. 2nd Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 2nd Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Cr.Memo Line"."Amount Com. 2nd Salesperson" where("Document No." = field("No.")));
        }
        field(58007; "3rt Salesperson Code"; Code[10])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58008; "Amount Com. 3rt Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 3rt Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Cr.Memo Line"."Amount Com. 3rt Salesperson" where("Document No." = field("No.")));
        }
        //-Q17181 FIN005
    }

}