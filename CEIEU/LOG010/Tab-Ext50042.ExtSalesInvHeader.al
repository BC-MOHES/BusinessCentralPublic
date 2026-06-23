tableextension 50042 "ExtSalesInvHeader" extends "Sales Invoice Header"
{
    fields
    {
        field(50002; "Flete - Precio/Kg (Euros)"; Decimal)
        {
            Caption = 'Freight - Price/Kg (Euros)';
            DataClassification = ToBeClassified;
        }

        field(50003; "Importe Seguro (Divisa)"; Decimal)
        {
            Caption = 'Insurance Amount (Currency)';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Invoice Line"."Importe Seguro (Divisa)" WHERE("Document No." = FIELD("No.")));
            Editable = false;
        }
        field(50004; "Gastos Aduana Destino (Euros)"; Decimal)
        {
            Caption = 'Customs Expenses Destination (Euros)';
            DataClassification = ToBeClassified;
        }
        field(50005; "Gastos Aduana Destino (Divisa)"; Decimal)
        {
            Caption = 'Customs Expenses Destination (Currency)';
            DataClassification = ToBeClassified;
        }
        field(50006; "Flete - Precio/Kg (Divisa)"; Decimal)
        {
            Caption = 'Freight - Price/Kg (Currency)';
            DataClassification = ToBeClassified;
        }

        field(50007; "Importe Flete (Divisa)"; Decimal)
        {
            Caption = 'Freight Amount (Currency)';
            DataClassification = ToBeClassified;
        }
        field(500100; "Importe Flete"; Decimal)
        {
            Caption = 'Freight Amount';
            DataClassification = ToBeClassified;
        }
        field(50020; "Receivable Bank"; Code[20])
        {
            Caption = 'Receivable Bank';
            DataClassification = ToBeClassified;
            TableRelation = "Bank Account";
        }

        field(50021; "Población Incoterm"; Code[10])
        {
            Caption = 'Incoterm Population';
            DataClassification = ToBeClassified;
            TableRelation = "Población Incoterm";
        }
        field(50030; "Muestra"; Boolean)
        {
            Caption = 'Sample';
            DataClassification = ToBeClassified;
        }
        field(50040; "Customer Ends"; Code[20])
        {
            Caption = 'Customer Ends';
            DataClassification = ToBeClassified;
            TableRelation = Customer;
        }
        field(50095; "FacturacionDispAdicionalTer"; Boolean)
        {
            Caption = 'Issued by a third party in accordance with a regulatory requirement';
            DataClassification = ToBeClassified;
        }
        field(50096; "Ref. Externa"; Text[60])
        {
            Caption = 'External Ref.';
            DataClassification = ToBeClassified;
        }
        field(50097; "Factura Simplificada Id. Dest."; Boolean)
        {
            Caption = 'Simplified Invoice Destination ID';
            DataClassification = ToBeClassified;
        }
        field(50098; "Situación del Inmueble"; Option)
        {
            Caption = 'Property Location';
            DataClassification = ToBeClassified;
            OptionMembers = " ","1 Inmueble con referencia catastral situado en cualquier punto del territorio español","excepto País Vasco y Navarra","2 Inmueble situado en la Comunidad Autónoma del País Vasco o en la Comunidad Foral de Navarra","3 Inmueble en cualquiera de las situaciones anteriores pero sin referencia catastral","4 inmueble situado en el extrangero";
        }
        field(50099; "Ref. Catastral"; Text[30])
        {
            Caption = 'Cadastral Ref.';
            DataClassification = ToBeClassified;
        }

        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
        }
        //+Q17181 FIN005
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            FieldClass = FlowField;
            CalcFormula = Sum("Sales Invoice Line"."Amount Com. Salesperson" where("Document No." = field("No.")));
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
            CalcFormula = Sum("Sales Invoice Line"."Amount Com. 2nd Salesperson" where("Document No." = field("No.")));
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
            CalcFormula = Sum("Sales Invoice Line"."Amount Com. 3rt Salesperson" where("Document No." = field("No.")));
        }
        //-Q17181 FIN005
        //+Q15942 FR
        field(58092; "Shipping E-mail"; Text[100])
        {
            Caption = 'Shipping E-mail';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        //-Q15942 FR

    }
}
