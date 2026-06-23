tableextension 50041 ExtManufacturer extends Manufacturer
{
    LookupPageId = "Manufacturer Card";

    fields
    {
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
        field(50010; "Post Code"; Code[10])
        {
            Caption = 'Post Code';
            TableRelation = "Post Code";
        }
        field(50011; Blocked; Enum "Vendor Blocked")
        {
            Caption = 'Blocked';
        }

    }
}
