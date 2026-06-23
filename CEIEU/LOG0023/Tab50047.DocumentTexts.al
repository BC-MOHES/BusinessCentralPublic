table 50047 "Document Texts"
{
    //Q18249 LOG0023
    Caption = 'Document Texts';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Type"; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = Country,Customer,Item,Document;
            OptionCaption = 'Country,Customer,Item,Document';
        }
        field(2; "Document Type"; Text[20])
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }
        field(3; "Code"; Code[20])
        {
            Caption = 'Code';
            DataClassification = ToBeClassified;
            TableRelation = if (Type = CONST("Country")) "Country/Region"
            else
            if (Type = CONST("Customer")) Customer
            else
            if (Type = CONST("Item")) Item
            else
            if (Type = CONST("Document")) "Sales Header"."No.";

        }
        field(4; Line; Integer)
        {
            Caption = 'Line';
            DataClassification = ToBeClassified;
            Editable = false;

        }
        field(5; Use; Text[20])
        {
            Caption = 'Use';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Text"; Text[250])
        {
            Caption = 'Text';
            DataClassification = ToBeClassified;
        }
        field(7; "ZY Line Position"; Integer)
        {
            Caption = 'Line Position';
            DataClassification = ToBeClassified;
        }
        field(8; "Fecha inicio"; Date)
        {
            Caption = 'Start date';
            DataClassification = ToBeClassified;
        }
        field(9; "Fecha fin"; Date)
        {
            Caption = 'End date';
            DataClassification = ToBeClassified;
        }

    }
    keys
    {
        key(PK; "Type", "Document Type", "Code", Line, Use)
        {
            Clustered = true;
        }
        key(line; Type, Code, Line)
        {
        }
    }

    trigger OnInsert()
    var
        DocumentTexts: Record "Document Texts";
    begin
        DocumentTexts.Reset();
        DocumentTexts.SetCurrentKey(Type, Code, Line);
        DocumentTexts.SetRange(type, type);
        DocumentTexts.SetRange(code, Code);
        //DocumentTexts.SetRange(Line, Line);
        //DocumentTexts.SetAscending(line, false);
        if DocumentTexts.FindLast() then
            Line := DocumentTexts.Line + 10000
        else
            Line := 10000;
        Use := 'Factura';
        "ZY Line Position" := FindLastLinePosition() + 1;


    end;

    procedure FindLastLinePosition(): Integer
    var
        DocumentText: Record "Document Texts";
    begin
        DocumentText.Reset();
        DocumentText.SetRange(Type, Type);
        DocumentText.SetRange("Document Type", "Document Type");
        DocumentText.SetRange(Code, Code);
        DocumentText.SetCurrentKey("ZY Line Position");
        DocumentText.Ascending(true);
        if DocumentText.FindLast() then
            exit(DocumentText."ZY Line Position")
        else
            exit(0);
    end;
}
