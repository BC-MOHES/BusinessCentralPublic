table 50045 "Order status Code"
{
    // //>> ASB130416
    // MOEHS, poner la tabla como Pública

    Caption = 'Order status Code';
    DataPerCompany = false;
    DrillDownPageID = 50090;
    LookupPageID = 50090;

    fields
    {
        field(1;"Code";Code[10])
        {
            Caption = 'Code';
        }
        field(2;Description;Text[30])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1;"Code")
        {
        }
    }

    fieldgroups
    {
    }
}

