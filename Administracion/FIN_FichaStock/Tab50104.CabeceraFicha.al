table 50104 "Cabecera Ficha"
{
    Caption = 'Cabecera Ficha';

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;

        }
        field(2; "User"; Code[50])
        {

        }
        field(3; "Date"; Date)
        {

        }
        field(4; "Time"; Time)
        {

        }
        field(5; "Type"; Option)
        {
            OptionMembers = "Stock","Horas";
        }

    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        ConfFabr: Record "Manufacturing Setup";
        NoSeries: Record "No. Series";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
    begin
        IF "No." = '' THEN BEGIN
            ConfFabr.Get();
            if Type = Type::Stock then begin
                ConfFabr.TestField("No. serie Ficha Stock");
                NoSeries.Get(ConfFabr."No. serie Ficha Stock");
            end;
            if Type = Type::Horas then begin
                ConfFabr.TestField("No. serie Ficha Horas");
                NoSeries.Get(ConfFabr."No. serie Ficha Horas");
            end;
            "No." := NoSeriesManagement.GetNextNo(NoSeries.Code, WorkDate, true);

        END;
        User := UserId;
    end;
}