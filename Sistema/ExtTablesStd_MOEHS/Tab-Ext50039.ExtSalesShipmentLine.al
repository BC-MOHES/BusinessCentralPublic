tableextension 50039 "ExtSales Shipment Line" extends "Sales Shipment Line"
{
    fields
    {
        //+Q17181 FIN005
        field(50005; "Importe Seguro (Divisa)"; Decimal)
        {
            Caption = 'Insurance Amount (Currency)';
            DataClassification = ToBeClassified;
        }
        //-Q17181 FIN005
        field(50095; "Orig. Lin. bienes en consigna"; text[20])
        {
            Caption = 'Original Lin. consigned goods';
            DataClassification = ToBeClassified;
        }
        field(50096; "Perdida bienes en consigna"; Boolean)
        {
            Caption = 'Loss of goods in storage';
            DataClassification = ToBeClassified;
        }
        field(50097; "Devolucion bienes en consigna"; Boolean)
        {
            Caption = 'Return goods in consignment';
            DataClassification = ToBeClassified;
        }
        field(50098; "Lin. exp. bienes en consigna"; Boolean)
        {
            Caption = 'Lin. exp. bienes en consigna';
            DataClassification = ToBeClassified;
        }
        field(50099; "Bienes en consigna exp no."; Code[20])
        {
            Caption = 'Consigned goods exp no.';
            DataClassification = ToBeClassified;
        }
        field(50100; "Pallet Code"; Code[20])
        {
            Caption = 'Pallet Code';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = filter(Pallet));
        }

        field(51000; "Incluido en factura"; Boolean)
        {
            Caption = 'Included in invoice';
            DataClassification = ToBeClassified;
        }

        //+Q17181 FIN005
        field(58002; "Salesperson Code"; Code[10])
        {
            Caption = 'Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58003; "% Commission Salesperson"; Decimal)
        {
            Caption = '% Commission Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58005; "2nd Salesperson Code"; Code[10])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58006; "% Commission 2nd Salesperson"; Decimal)
        {
            Caption = '% Commission 2nd Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58007; "Amount Com. 2nd Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 2nd Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58008; "3rt Salesperson Code"; Code[10])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58009; "% Commission 3rt Salesperson"; Decimal)
        {
            Caption = '% Commission 3rt Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58010; "Amount Com. 3rt Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 3rt Salesperson';
            DataClassification = ToBeClassified;
        }
        //-Q17181 FIN005
    }
}
