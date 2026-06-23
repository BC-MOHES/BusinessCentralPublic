tableextension 50037 "ExtGeneral Ledger Setup" extends "General Ledger Setup"
{
    fields
    {
        field(50000; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";

        }
        field(50001; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
        field(50002; "MOEHS Tasks Account Nos."; Code[10])
        {
            Caption = 'MOEHS Tasks Account Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        //+Q17181 FIN005
        field(50003; "Commissions Nos."; Code[10])
        {
            Caption = 'Commissions Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        //-Q17181 FIN005
        field(50004; "Incidencias Nos."; Code[10])
        {
            Caption = 'Incident serial number';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50005; "Contact Person Nos."; Code[10])
        {
            Caption = 'Contact Person Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50006; "Contact Purchase Nos."; Code[10])
        {
            Caption = 'Contact Purchase Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
    }
}
