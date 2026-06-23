table 50023 "Shipments Specifications"
{
    Caption = 'Shipments Specifications';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Specifications No."; Code[20])
        {
            DataClassification = CustomerContent;
            Editable = false;
            Caption = 'Specifications No.';

            trigger OnValidate()
            begin
                TestNoSeries();
            end;
        }
        field(2; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;


            trigger OnValidate()
            var
                Item: Record Item;
            begin
                TestField("Customer No.");
                if "Item No." <> '' then begin
                    Item.Get("Item No.");
                    "Item Name" := Item.Description;
                end;
            end;
        }
        field(3; "Item Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Name';
            Editable = false;
        }
        field(4; "Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            NotBlank = true;
            TableRelation = Customer;

            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if "Customer No." <> '' then begin
                    Customer.get("Customer No.");
                    "Customer Name" := Customer.Name;
                end;

            end;
        }
        field(5; "Customer Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Name';
            Editable = false;
        }
        field(6; "Logistic Request"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'Logistic Request';
        }
        field(7; "Location Request"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Request';
        }
        field(8; "Laboratory Request"; Text[2048])
        {
            DataClassification = CustomerContent;
            Caption = 'Laboratory Request';
        }
        field(9; "Client Remarks"; Text[2048])
        {
            Caption = 'Client Remarks';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Customer No.", "Item No.")
        {
            Clustered = true;
        }
    }

    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;


    trigger OnInsert()
    begin
        if "Specifications No." = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField("Specification Nos.");
            "Specifications No." := NoSeriesMgt.GetNextNo(SalesSetup."Specification Nos.", WorkDate(), true);
        end;
    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

    local procedure TestNoSeries()
    begin

        if "Specifications No." <> xRec."Specifications No." then begin
            SalesSetup.Get();
            NoSeriesMgt.TestManual(SalesSetup."Customer Nos.");
        end;
    end;
}