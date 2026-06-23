/// <summary>
/// Table Maintenance Order (ID 50006).
/// </summary>
table 50006 "Maintenance Order"
{

    Caption = 'Maintenance Order';
    // DrillDownPageID = 5012508;
    // LookupPageID = 5012508;

    fields
    {
        field(10; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Maint. Order,Maint. Order Archive,Maint. Order Template';
            OptionMembers = "Maint. Order","Maint. Order Archive","Maint. Order Template";
        }
        field(20; "Document No."; Code[20]) // Es el mismo campo que "No" en Navision
        {
            Caption = 'Document No.';

            trigger OnValidate()
            var
                vbleMaintenanceSetup: Record "Manufacturing Setup";
                vbleNoSeries: Record "No. Series";
                NoSeriesManagement: Codeunit "NoSeriesManagement";
            begin
                IF "Document No." <> xRec."Document No." THEN BEGIN
                    vbleMaintenanceSetup.GET;

                    //DTM. hay que hacerlo con un case segun el tio de orden


                    case "Order Type" of
                        "Order type"::Mantenimiento:
                            begin
                                NoSeriesManagement.TestManual(vbleMaintenanceSetup."Ord. Mant. Mantenimiento Nos.");
                            end;
                        "Order type"::Limpieza:
                            begin
                                NoSeriesManagement.TestManual(vbleMaintenanceSetup."Ord. Mant. Limpieza Nos.");
                            end;
                        "Order type"::Ajustes:
                            begin
                                NoSeriesManagement.TestManual(vbleMaintenanceSetup."Ord. Mant. Ajustes Nos.");
                            end;
                        "Order type"::NOenOPs:
                            begin
                                NoSeriesManagement.TestManual(vbleMaintenanceSetup."Ord. Mant. NO en OPs Nos.");
                            end;
                        "Order type"::Destruccion:
                            begin
                                NoSeriesManagement.TestManual(vbleMaintenanceSetup."Ord. Mant. Destroy Nos.");
                            end;
                        "Order type"::Ecologia:
                            begin
                                NoSeriesManagement.TestManual(vbleMaintenanceSetup."Ord. Mant. Ecologia Nos.");
                            end;
                    end;
                END;
            end;
        }
        field(21; "Order status"; Enum "Production Order Status")
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Production Order".Status where("No." = field("Prod. Order No.")));
        }
        field(30; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'New,Released,Finished,Rejected,Approved';
            OptionMembers = New,Released,Finished,Rejected,Approved;
        }
        field(40; "Order Date"; Date)
        {
            Caption = 'Order Date';
        }
        field(50; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(60; "Order Type"; Option)
        {
            Caption = 'Order Type';
            OptionCaption = 'Mantenimiento,Limpieza,Ajustes,NOenOPs,Destruccion,Ecologia';
            OptionMembers = "Mantenimiento","Limpieza","Ajustes","NOenOPs","Destruccion","Ecologia";
        }
        field(70; "Order Description"; Text[30])
        {
            Caption = 'Order Description';
        }
        field(80; "Order Description 2"; Text[30])
        {
            Caption = 'Order Description 2';
        }
        field(90; "Created-by"; code[20])
        {
            Caption = 'Created-by';
        }
        field(100; "Approved-by"; Code[20])
        {
            Caption = 'Approved-by';
        }

        field(110; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            TableRelation = "Production Order"."No.";
        }

    }

    keys
    {
        key(Key1; "Document Type", "Document No.")
        {
        }

    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        Text001: Label 'You cannot delete the Order as it has associated movements.';
    begin
        //-->INTERNA013
        ItemLedgEntry.Reset();
        ItemLedgEntry.SetRange("Document No.", "Document No.");
        if ItemLedgEntry.FindFirst() then begin
            Error(Text001);
        end;
        //<--INTERNA013

        MaintenanceOrderLine.RESET;
        MaintenanceOrderLine.SETRANGE("Document Type", "Document Type");
        MaintenanceOrderLine.SETRANGE("Document No.", "Document No.");
        IF NOT MaintenanceOrderLine.ISEMPTY THEN BEGIN
            MaintenanceOrderLine.DELETEALL(TRUE);
        END;
    end;


    trigger OnInsert()
    var
        vbleMaintenanceSetup: Record "Manufacturing Setup";
        vbleNoSeries: Record "No. Series";
        NoSeriesManagement: Codeunit "NoSeriesManagement";
    begin

        IF "Document No." = '' THEN BEGIN
            vbleMaintenanceSetup.GET;

            /// hacer controles segun el tipo de Orden de mantenimiento

            case "Order Type" of
                "Order type"::Mantenimiento:
                    begin
                        vbleMaintenanceSetup.TESTFIELD("Ord. Mant. Mantenimiento Nos.");
                        vbleNoSeries.GET(vbleMaintenanceSetup."Ord. Mant. Mantenimiento Nos.");
                    end;
                "Order type"::Limpieza:
                    begin
                        vbleMaintenanceSetup.TESTFIELD("Ord. Mant. Limpieza Nos.");
                        vbleNoSeries.GET(vbleMaintenanceSetup."Ord. Mant. Limpieza Nos.");
                    end;
                "Order type"::Ajustes:
                    begin
                        vbleMaintenanceSetup.TESTFIELD("Ord. Mant. Ajustes Nos.");
                        vbleNoSeries.GET(vbleMaintenanceSetup."Ord. Mant. Ajustes Nos.");
                    end;
                "Order type"::NOenOPs:
                    begin
                        vbleMaintenanceSetup.TESTFIELD("Ord. Mant. NO en OPs Nos.");
                        vbleNoSeries.GET(vbleMaintenanceSetup."Ord. Mant. NO en OPs Nos.");
                    end;
                "Order type"::Destruccion:
                    begin
                        vbleMaintenanceSetup.TESTFIELD("Ord. Mant. Destroy Nos.");
                        vbleNoSeries.GET(vbleMaintenanceSetup."Ord. Mant. Destroy Nos.");
                    end;
                "Order type"::Ecologia:
                    begin
                        vbleMaintenanceSetup.TESTFIELD("Ord. Mant. Ecologia Nos.");
                        vbleNoSeries.GET(vbleMaintenanceSetup."Ord. Mant. Ecologia Nos.");
                    end;
            end;


            "Document No." := NoSeriesManagement.GetNextNo(vbleNoSeries.Code, WORKDATE, TRUE)
        END;

        "Order Date" := WORKDATE;
        VALIDATE("Posting Date", WORKDATE);
    end;

    trigger OnRename()
    begin
        ERROR(Text001, TABLECAPTION);
    end;

    var
        MaintenanceOrderLine: Record "Maintenance Order Line";
        MaintenanceSetup: Record "Inventory Setup";
        ProdOrder: Record "Production Order";
        // NavigateForm: Page "344";
        // NoSeriesMgt: Codeunit "396";
        Text001: Label 'You cannot rename a %1.';
        Text003: Label 'If maintenance will be accomplishes by vendor %1, no items or resources may be entered in the lines. ';
        Text004: Label 'The appropriate lines must be deleted manually.';
        Text005: Label 'The value of the field %1 cannot be changed, because a prod. order exist for %2 %3.';
        Text006: Label 'Deleting the %1 %2 will cause the associated prod. order to be deleted. Do you want to continue?';
        Text007: Label 'If maintenance will not be accomplishes by a vendor, no G/L Accounts may be entered in the lines. ';
        Text008: Label 'The %1 cannot be changed when lines already exist.';

}

