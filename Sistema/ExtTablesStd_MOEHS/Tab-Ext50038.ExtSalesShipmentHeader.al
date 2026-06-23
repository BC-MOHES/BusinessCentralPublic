tableextension 50038 "ExtSales Shipment Header" extends "Sales Shipment Header"
{
    fields
    {
        field(50000; "Packing List No."; Code[20])
        {
            Caption = 'Packing List No.';
            //DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = Lookup("Posted Whse. Shipment Line"."No." WHERE("Posted Source No." = FIELD("No.")));
        }
        field(50001; "Población Incoterm"; Code[10])
        {
            Caption = 'Incoterm Population';
            DataClassification = ToBeClassified;
            TableRelation = "Población Incoterm"."City Code";
        }
        //+Q17181 FIN005
        field(50003; "Importe Seguro (Divisa)"; Decimal)
        {
            Caption = 'Insurance Amount (Currency)';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Shipment Line"."Importe Seguro (Divisa)" WHERE("Document No." = FIELD("No.")));
            Editable = false;
        }
        field(50005; "Gastos Aduana Destino (Euros)"; Decimal)
        {
            Caption = 'Customs Expenses Destination (Currency)';
            DataClassification = ToBeClassified;
        }

        field(50007; "Importe Flete (Divisa)"; Decimal)
        {
            Caption = 'Freight Amount (Currency)';
            DataClassification = ToBeClassified;
        }
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Shipment Line"."Amount Com. Salesperson" where("Document No." = field("No.")));
        }
        field(58006; "Amount Com. 2nd Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 2nd Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Shipment Line"."Amount Com. 2nd Salesperson" where("Document No." = field("No.")));
        }
        field(58008; "Amount Com. 3rt Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 3rt Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Shipment Line"."Amount Com. 3rt Salesperson" where("Document No." = field("No.")));
        }
        //-Q17181 FIN005
        field(58005; "2nd Salesperson Code"; Code[10])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
        }
        field(58007; "3rt Salesperson Code"; Code[10])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser";
        }
        field(58012; "OCR Image"; Blob)
        {
            Subtype = Bitmap;
            DataClassification = ToBeClassified;
        }
        field(58013; "Texto OCR"; Code[20])
        {
            Caption = 'OCR text';
            DataClassification = ToBeClassified;
        }
    }
}
