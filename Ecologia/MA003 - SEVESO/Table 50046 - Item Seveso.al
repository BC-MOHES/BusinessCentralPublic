table 50046 "Item Seveso"
{
    Caption = 'Item Seveso';
    DataPerCompany = false;

    fields
    {
        field(10; Item; Code[20])
        {
            TableRelation = Item;
        }
        field(20; "Seveso Code"; Code[10])
        {
            TableRelation = "Seveso Category".Code;
        }
        field(30; Description; Text[100])
        {
            CalcFormula = Lookup("Seveso Category".Description WHERE(Code = FIELD("Seveso Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Lower Th"; Decimal)
        {
            CalcFormula = Lookup("Seveso Category"."Lower Th" WHERE(Code = FIELD("Seveso Code")));
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Seveso Category"."Lower Th";
        }
        field(50; "Upper Th"; Decimal)
        {
            CalcFormula = Lookup("Seveso Category"."Upper Th" WHERE(Code = FIELD("Seveso Code")));
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "Seveso Category"."Upper Th";
        }
    }

    keys
    {
        key(Key1; Item, "Seveso Code")
        {
        }
    }

    fieldgroups
    {
    }
}

