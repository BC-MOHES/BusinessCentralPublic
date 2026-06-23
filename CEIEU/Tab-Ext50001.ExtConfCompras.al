tableextension 50001 "ExtConfCompras" extends "Purchases & Payables Setup"
{
    fields
    {
        field(50000; "Purch. Template Code."; Code[20])
        {
            Caption = 'Purch. Template Code.';
            DataClassification = ToBeClassified;
            TableRelation = "Customer Templ.";
        }
        field(50001; "Gen. Prod. Posting Group 1"; Code[10])
        {
            Caption = 'Gen. Prod. Posting Group 1';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Product Posting Group";
        }
        field(50002; "VAT Prod. Posting Group 1"; Code[10])
        {
            Caption = 'VAT Prod. Posting Group 1';
            DataClassification = ToBeClassified;
            TableRelation = "VAT Product Posting Group";
        }
        field(50003; "Gen. Prod. Posting Group 2"; Code[10])
        {
            Caption = 'Gen. Prod. Posting Group 2';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Product Posting Group";
        }
        field(50004; "VAT Prod. Posting Group 2"; Code[10])
        {
            Caption = 'VAT Prod. Posting Group 2';
            DataClassification = ToBeClassified;
            TableRelation = "VAT Product Posting Group";
        }
        field(50005; "VAT Bus. Posting Group vendor"; Code[10])
        {
            Caption = 'VAT Bus. Posting Group vendor';
            DataClassification = ToBeClassified;
            TableRelation = "VAT Business Posting Group";
        }

        field(50010; "Consolidated Company"; Text[30])
        {
            Caption = 'Consolidated Company';
            DataClassification = ToBeClassified;
            TableRelation = Company.Name;
        }
        field(50011; "Genera pedidos intercompany"; Boolean)
        {
            Caption = 'Generate intercompany orders';
            DataClassification = ToBeClassified;
        }
        field(50012; "Nº serie Fabricante MOEHS New"; Code[30])
        {
            Caption = 'Serial No. Manufacturer MOEHS';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50020; "Nº serie Fabricante MOEHS"; Code[30])
        {
            Caption = 'Nº serie Fabricante MOEHS';
            DataClassification = ToBeClassified;
            TableRelation = "Manufacturer Moehs".Code;
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambio de TableRelation';
        }
        //Q15964-
        field(50021; "Shipping Document Category"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Document Ranking';
            //TableRelation = "CDC Document Category";
        }
        field(50022; "Delivery requirements Path"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'Delivery requirements Path';
        }
        field(50023; "Temporary Folder for Printing"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'Temporary Folder for Printing';
        }
        //Q15964+
        field(50050; "Proposal Nos."; Code[10])
        {
            Caption = 'Proposal Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50052; "Vendor Posting Group"; Code[10])
        {
            Caption = 'Vendor Posting Group';
            DataClassification = ToBeClassified;
            TableRelation = "Vendor Posting Group";
        }
        field(50053; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            DataClassification = ToBeClassified;
            TableRelation = "Payment Terms";
        }
        field(50054; "Payment Method Code"; Code[10])
        {
            Caption = 'Payment Method Code';
            DataClassification = ToBeClassified;
            TableRelation = "Payment Method";
        }
        field(50055; "Gen. Bus. Posting Group"; Code[10])
        {
            Caption = 'Gen. Bus. Posting Group';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Business Posting Group";
        }
        field(50056; "VAT Bus. Posting Group"; Code[10])
        {
            Caption = 'VAT Bus. Posting Group';
            DataClassification = ToBeClassified;
            TableRelation = "VAT Business Posting Group";
        }
        field(50057; "Contract Nos."; Code[10])
        {
            Caption = 'Contract serial number';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50058; "Delivery Req. Spanish"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Req. Spanish';
            //TableRelation = "CDC Document Category";
        }
        field(50059; "Delivery Req. English"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Delivery Req. English';
            //TableRelation = "CDC Document Category";
        }
    }
}
