tableextension 50043 "ExtSalesInvLine" extends "Sales Invoice Line"
{
    fields
    {
        //+Q17181 FIN005
        field(50005; "Importe Seguro (Divisa)"; Decimal)
        {
            Caption = 'Insurance Amount (Currency)';
            DataClassification = ToBeClassified;
        }
        field(58002; "Salesperson Code"; Code[10])
        {
            Caption = 'Salesperson Code';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58003; "% Commission Salesperson"; Decimal)
        {
            Caption = '% Commission Salesperson';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58005; "2nd Salesperson Code"; Code[10])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58006; "% Commission 2nd Salesperson"; Decimal)
        {
            Caption = '% Commission 2nd Salesperson';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58007; "Amount Com. 2nd Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 2nd Salesperson';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58008; "3rt Salesperson Code"; Code[10])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58009; "% Commission 3rt Salesperson"; Decimal)
        {
            Caption = '% Commission 3rt Salesperson';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(58010; "Amount Com. 3rt Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 3rt Salesperson';
            DataClassification = ToBeClassified;
            editable = false;
        }
        //-Q17181 FIN005
        field(58011; "Packing List No."; Code[20])
        {
            Caption = 'Packing List No.';
            DataClassification = ToBeClassified;
            TableRelation = "Cab. Pre-Packing List"."Envío" where("Tipo Registro" = filter("Hist. Cab. Packing List"));
        }

        field(58012; "Packing List No. Invoice"; Code[20])
        {
            Caption = 'Packing List No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Cab. Pre-Packing List"."Nº Prepacking" where("Tipo Registro" = const("Cab. Packing List"), "Nº Pedido" = field("Order No.")));

        }
    }
}
