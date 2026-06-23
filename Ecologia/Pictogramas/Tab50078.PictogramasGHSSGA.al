/// <summary>
/// Table Pictogramas GHS/SGA (ID 50078).
/// </summary>
table 50078 "Pictogramas GHS/SGA"
{
    Caption = 'Pictogramas GHS/SGA';
    DataClassification = ToBeClassified;
    LookupPageId = "List Pictograms GHS/SGA";
    DrillDownPageId = "List Pictograms GHS/SGA";
    DataCaptionFields = Cod, Description;

    fields
    {
        field(10; Cod; Code[10])
        {
            Caption = 'Cod';
            DataClassification = ToBeClassified;
        }
        field(20; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(25; Type; Option)
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Warehouse","Transport","Manage";
            OptionCaption = ' ,Almacén,Transporte,Manipulación';
        }
        field(30; Image; Blob)
        {
            Caption = 'Image';
            DataClassification = ToBeClassified;
            Subtype = Bitmap;
            Compressed = false;
        }
        field(40; Phrase; Blob)
        {
            Caption = 'Phrase';
            DataClassification = ToBeClassified;
            Subtype = Memo;
        }
        field(50; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(60; "Modification Date"; Date)
        {
            Caption = 'Modification Date';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(70; "Last User"; Text[30])
        {
            Caption = 'Last User';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
    keys
    {
        key(PK; Cod)
        {
            Clustered = true;
        }
    }

    /// <summary>
    /// SetWPhrase.
    /// </summary>
    /// <param name="NewWPhrase">Text.</param>
    procedure SetWPhrase(NewWPhrase: Text)

    var
        OutStream: OutStream;
    begin
        Clear(Phrase);
        Phrase.CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(NewWPhrase);
        Modify;
    end;

    /// <summary>
    /// GetWPhrase.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetWPhrase(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields(Phrase);
        Phrase.CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.ReadAsTextWithSeparator(InStream, TypeHelper.LFSeparator));
    end;

    var
        myInt: Integer;


    trigger OnInsert()
    begin
        "Creation Date" := Today;
        "Last User" := UserId;
    end;

    trigger OnModify()
    begin
        "Modification Date" := Today;
        "Last User" := UserId;
    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}



