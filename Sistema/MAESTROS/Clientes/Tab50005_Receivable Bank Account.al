table 50005 "Receivable Bank Account"
{

    Caption = 'Banco de cobro';
    DataPerCompany = true;

    fields
    {
        field(1; "Option Type"; Option)
        {
            Caption = 'Option Type';
            OptionCaption = 'Country,Customer';
            OptionMembers = Country,Customer;

            trigger OnValidate()
            begin
                IF "Option Type" <> xRec."Option Type" THEN
                    VALIDATE("Country/Customer Code", '');
            end;
        }
        field(2; "Country/Customer Code"; Code[10])
        {
            Caption = 'Country/Customer Code';
            TableRelation = IF ("Option Type" = CONST(Country)) "Country/Region".Code
            ELSE
            IF ("Option Type" = CONST(Customer)) Customer."No.";

            trigger OnValidate()
            begin
                IF "Country/Customer Code" = '' THEN BEGIN
                    Name := '';
                    EXIT;
                END;
                IF ("Option Type" = "Option Type"::Country) AND (Pais.GET("Country/Customer Code")) THEN
                    Name := Pais.Name;
                IF ("Option Type" = "Option Type"::Customer) AND (Clie.GET("Country/Customer Code")) THEN
                    Name := Clie.Name;
            end;
        }
        field(5; Name; Text[50])
        {
            Caption = 'Name';
            Editable = false;
        }
        field(10; "Receivable bank"; Code[20])
        {
            Caption = 'Receivable bank';
            Description = 'MOEHS';
            TableRelation = "Bank Account";

            trigger OnValidate()
            begin
                IF ("Receivable bank" <> '') AND (Bank.GET("Receivable bank")) THEN
                    "Bank Name" := Bank.Name
                ELSE
                    "Bank Name" := '';
            end;
        }
        field(12; "Bank Name"; Text[50])
        {
            Caption = 'Bank Name';
            Editable = false;
        }
        field(13; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Description = '005';
            TableRelation = Currency.Code;
        }
    }

    keys
    {
        key(Key1; "Option Type", "Country/Customer Code", "Currency Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Bank: Record "Bank Account";
        Pais: Record "Country/Region";
        Clie: Record Customer;
}

