/// <summary>
/// Table Waste Shipment Header (ID 50108).
/// </summary>
/// 
/// XGG 170624 - Nueva funcionalidad para residuos
/// 
table 50108 "Waste Shipment Header"
{
    Caption = 'Waste Shipment Header';
    DataClassification = ToBeClassified;

    fields
    {
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(20; "Document Date"; Date)
        {
            Caption = 'Document Date';
        }
        field(30; "Last modif. date"; Date)
        {
            Caption = 'Last modif. date';
        }
        field(40; "Created by"; Code[30])
        {
            Caption = 'Created by';
        }
        field(50; "Modify by"; Code[30])
        {
            Caption = 'Modify by';
        }
        field(60; "Send Date"; Date)
        {
            Caption = 'Send Date';
        }
        field(70; Vendor; Code[20])
        {
            Caption = 'Vendor';
            TableRelation = Vendor;
        }
        field(80; "Vendor Description"; Text[100])
        {
            Caption = 'Vendor Description';
            ObsoleteState = Removed;
            ObsoleteReason = 'No estaba apuntando a ninguna tabla';
        }
        field(85; "Vendor Description New"; Text[100])
        {
            Caption = 'Vendor Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field(Vendor)));
            Editable = false;
        }
        field(86; "Deliver to"; Code[20])
        {
            Caption = 'Deliver to';
            TableRelation = Vendor;
        }
        field(87; "Deliver to Description"; Text[100])
        {
            Caption = 'Deliver to Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Name where("No." = field("Deliver to")));
            Editable = false;
        }
        field(90; Address; Text[100])
        {
            Caption = 'Address';
            ObsoleteState = Removed;
            ObsoleteReason = 'No estaba apuntando a ninguna tabla';
        }
        field(91; "Shipping Adress Code"; Code[10])
        {
            Caption = 'Shipping Address Code';
            // FieldClass = FlowField;
            // CalcFormula = lookup("Order Address".Address where("Vendor No." = field(Vendor)));
            TableRelation = "Order Address".Code where("Vendor No." = field(Vendor));

            trigger OnValidate()
            begin
                CalcFields("Shipping Adress Name");
                CalcFields("Shipping Adress");
                CalcFields(City);
                CalcFields("Post Code");
                CalcFields(County);
            end;
        }
        field(95; "Adress New"; Text[100])
        {
            Caption = 'Address';
            FieldClass = FlowField;
            CalcFormula = lookup(Vendor.Address where("No." = field(Vendor)));
            Editable = false;
        }
        field(96; "Shipping Adress"; Text[100])
        {
            Caption = 'Shipping Address';
            FieldClass = FlowField;
            CalcFormula = lookup("Order Address".Address where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code")));
            // TableRelation = "Order Address".Address where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code"));
            Editable = false;
        }
        field(97; "City"; Text[100])
        {
            Caption = 'City';
            FieldClass = FlowField;
            CalcFormula = lookup("Order Address".City where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code")));
            Editable = false;
        }
        field(98; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            FieldClass = FlowField;
            CalcFormula = lookup("Order Address"."Post Code" where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code")));
            Editable = false;
        }
        field(99; "County"; Text[100])
        {
            Caption = 'County';
            FieldClass = FlowField;
            CalcFormula = lookup("Order Address".County where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code")));
            Editable = false;
        }
        field(100; "Send it"; Boolean)
        {
            Caption = 'Send it';
        }
        field(101; "Shipping Adress Name"; Text[100])
        {
            Caption = 'Shipping Address Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Order Address".Name where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code")));
            // TableRelation = "Order Address".Address where("Vendor No." = field(Vendor), Code = field("Shipping Adress Code"));
            Editable = false;
        }
        field(110; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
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
        IF Rec."No." = '' THEN BEGIN
            ConfFabr.Get();
            ConfFabr.TestField("No. serie Residuos");
            NoSeries.Get(ConfFabr."No. serie Residuos");

            Rec."No." := NoSeriesManagement.GetNextNo(NoSeries.Code, WorkDate, true);
            Rec."Document Date" := Today;
            //Rec."Created by" := UserId;

        END;
    end;
}
