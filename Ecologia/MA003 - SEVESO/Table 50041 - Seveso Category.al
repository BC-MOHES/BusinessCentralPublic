table 50041 "Seveso Category"
{
    Caption = 'Seveso Category';
    DataPerCompany = false;

    fields
    {
        field(10;"Code";Code[10])
        {
            Caption = 'Category Code';
        }
        field(20;Description;Text[100])
        {
        }
        field(30;"Lower Th";Decimal)
        {
            Caption = 'Lower Threshold';
        }
        field(40;"Upper Th";Decimal)
        {
            Caption = 'Upper Threshold';
        }
        field(50;Groups;Option)
        {
            Caption = 'Grouping Id.';
            OptionCaption = 'HEALTH,PHYSICAL,ENVIRONMENT,OTHERS,NOMINATED';
            OptionMembers = SALUD,FISICOS,MEDIOAMBIENTE,OTROS,NOMINADAS;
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

