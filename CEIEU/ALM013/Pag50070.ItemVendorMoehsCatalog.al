page 50070 "Item Vendor Moehs Catalog"
{
    Caption = 'Item Vendor Moehs Catalog';
    DataCaptionFields = "Item No.";
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Prices & Discounts';
    SourceTable = "Item Vendor Moehs";
    DelayedInsert = true;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = Planning;
                    ToolTip = 'Specifies the number of the item that the alternate direct unit cost is valid for.';
                    Visible = true;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = Planning;
                    ToolTip = 'Specifies the variant of the item on the line.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = Planning;
                    ToolTip = 'Specifies the number of the vendor who offers the alternate direct unit cost.';

                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = Planning;
                }
                field(Address; Address)
                {
                    ApplicationArea = All;
                }
                field(City; City)
                {
                    ApplicationArea = All;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
                {
                    ApplicationArea = Planning;
                    ToolTip = 'Specifies a date formula for the amount of time it takes to replenish the item.';
                }
                field("Manufacturer Code"; "Manufacturer Code")
                {
                    ApplicationArea = Planning;
                }
                field("Manufacturer Name"; "Manufacturer Name")
                {
                    ApplicationArea = Planning;
                }
                field("Manufacturer Address"; "Manufacturer Address")
                {
                    ApplicationArea = All;
                }
                field("Manufacturer City"; "Manufacturer City")
                {
                    ApplicationArea = All;
                }
                field("Manufacturer Status"; "Manufacturer Status")
                {
                    ApplicationArea = Planning;
                }
                field("Max. Quantity"; "Max. Quantity")
                {
                    ApplicationArea = Planning;
                    //Editable = EditablePrecio;
                    trigger OnValidate()
                    begin
                        Approved := false;
                    end;
                }
                field(Approved; Approved)
                {
                    ApplicationArea = Planning;
                    Editable = false;
                }
                //ALM016 -
                field("Sampling Rules"; "Sampling Rules")
                {
                    ApplicationArea = Planning;
                }
                //ALM016 +
                field(Criticidad; Criticidad)
                {
                    ApplicationArea = All;
                }
                field("Clasificacion regulatoria"; "Clasificacion regulatoria")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = false;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Aprobar Proveedor/Fabricante")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Approve;
                Caption = 'Approve Vendor/Manufacturer';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    Text001: Label 'You are not authorized to approve Product/Vendor relationships';
                    Text002: Label 'You must inform the criticality of the product';
                begin
                    UserSetup.get(UserId);
                    UserSetup.CalcFields(Departamento);
                    ManufSetup.Get();
                    if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                        Error(Text001);


                    Rec.CalcFields(Criticidad);
                    Rec.CalcFields("Clasificacion regulatoria");
                    if Rec.Criticidad <> Rec.Criticidad::" " then begin
                        Rec.Approved := true;
                        //Rec."Manufacturer Status" := Rec."Manufacturer Status"::"Fabricante Aprobado";
                        Rec.Modify();
                        // if Rec."Clasificacion regulatoria" <> Rec."Clasificacion regulatoria"::" " then begin
                        //     Rec.Approved := true;
                        //     Rec."Manufacturer Status" := Rec."Manufacturer Status"::"Fabricante Aprobado";
                        // end
                        // else begin
                        //     Error('Debe informar la clasificación regulatoria del producto');
                        // end;
                    end
                    else begin
                        Error(Text002);
                    end;




                end;
            }
            action("Rechazar Proveedor/Fabricante")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Reject;
                Caption = 'Reject Vendor/Manufacturer';

                trigger OnAction()
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    Text001: Label 'You are not authorized to approve Product/Vendor relationships';
                begin
                    UserSetup.get(UserId);
                    UserSetup.CalcFields(Departamento);
                    ManufSetup.Get();
                    if UserSetup.Departamento <> ManufSetup."Approving QA Group" then
                        Error(Text001);
                    Rec.Approved := false;
                    Rec."Manufacturer Status" := Rec."Manufacturer Status"::Bloqueado;
                    Rec.Modify();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        EditablePrecio := true;
        if Rec.Approved then
            EditablePrecio := false;

    end;

    trigger OnOpenPage()
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
        if Rec.Approved then
            EditablePrecio := false;
    end;

    var
        ExtendedPriceEnabled: Boolean;
        EditablePrecio: Boolean;
}
