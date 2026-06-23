table 50004 "Manufacturer Moehs"
{
    LookupPageID = "Manufacturer Moehs List";
    DataPerCompany = false;
    fields
    {
        field(10; "Code"; Code[10])
        {
            Caption = 'Code';
            //NotBlank = true;
        }
        field(20; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(50001; "Search Name"; Code[100])
        {
            Caption = 'Search Name';
        }
        field(50002; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(50003; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(50004; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(50005; City; Text[30])
        {
            Caption = 'City';
        }
        field(50006; Contact; Text[100])
        {
            Caption = 'Contact';
        }
        field(50007; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(50008; "Territory Code"; Code[10])
        {
            Caption = 'Territory Code';
            TableRelation = Territory;
        }
        field(50009; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(50010; "Post Code"; Code[11])
        {
            ObsoleteState = Removed;
            ObsoleteReason = 'No tiene que apuntar a la tabla Post Code';
            Caption = 'Post Code';
            TableRelation = "Post Code";
        }
        field(50011; Blocked; Enum "Vendor Blocked")
        {
            Caption = 'Blocked';
        }
        field(50012; "New Post Code"; Code[11])
        {
            Caption = 'Post Code';
        }

    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Code", Name)
        {
        }

    }

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
        NoSeries: record "No. Series";
        PurchSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "NoSeriesManagement";

    trigger OnInsert();
    BEGIN
        IF Code = '' THEN BEGIN
            PurchasesPayablesSetup.GET;
            PurchasesPayablesSetup.TESTFIELD("Nº serie Fabricante MOEHS New");
            NoSeries.GET(PurchasesPayablesSetup."Nº serie Fabricante MOEHS New");
            Code := NoSeriesManagement.GetNextNo(NoSeries.Code, WORKDATE, TRUE);
        END;
    END;
}
