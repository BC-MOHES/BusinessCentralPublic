tableextension 50068 ExtJob extends Job
{
    fields
    {
        field(50000; Global; Boolean)
        {
            Caption = 'Global';
            DataClassification = ToBeClassified;
        }
        field(50010; "ItemNo"; Code[20])
        {
            Caption = 'Item No';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";

            trigger OnValidate()
            begin
                CalcFields("Item Description New");
            end;
        }
        field(50020; "Item Description"; Text[100])
        {
            Caption = 'Item Description';

            DataClassification = ToBeClassified;
            TableRelation = Item.Description where("No." = field(ItemNo));
            ObsoleteState = Removed;
            ObsoleteReason = 'Cambiado por campo calculado';
        }
        field(50021; "Item Description New"; Text[100])
        {
            Caption = 'Item Description';

            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description WHERE("No." = FIELD(ItemNo)));
        }
        field(50030; Unico; Boolean)
        {
            Caption = 'Unico';
            DataClassification = ToBeClassified;
        }
    }

    trigger OnInsert()
    var
        JobTask: Page "Copy Job Tasks";
    begin

    end;
}
