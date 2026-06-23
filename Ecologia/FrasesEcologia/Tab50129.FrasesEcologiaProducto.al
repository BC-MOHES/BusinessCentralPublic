table 50129 FrasesEcologiaProducto
{
    Caption = 'Item H and P Phrases';
    DataClassification = ToBeClassified;
    DataPerCompany = false;

    fields
    {
        field(1; ItemNo; Code[20])
        {
            Caption = 'Item No.';
            DataClassification = ToBeClassified;
            TableRelation = Item."No.";
            trigger OnValidate()
            begin
                CalcFields(Description);
            end;
        }

        field(2; Code; Code[50])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
            TableRelation = FrasesEcologia.Code;
        }
        field(3; Description; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(item.Description where("No." = field(ItemNo)));
            Editable = false;
        }
    }
    keys
    {
        key(PK; ItemNo, Code)
        {
            Clustered = true;
        }
    }
    var
        CompanyInfo: Record "Company Information";
        Text001: Label 'To make changes to the phrases, you must do so at the MATRIZ company.';

    trigger OnInsert()
    begin
        if CompanyInfo.get() then begin
            if not CompanyInfo.Master then
                Error(Text001);
        end;
    end;

    trigger OnModify()
    begin
        if CompanyInfo.get() then begin
            if not CompanyInfo.Master then
                Error(Text001);
        end;
    end;

    trigger OnDelete()
    begin
        if CompanyInfo.get() then begin
            if not CompanyInfo.Master then
                Error(Text001);
        end;
    end;


}