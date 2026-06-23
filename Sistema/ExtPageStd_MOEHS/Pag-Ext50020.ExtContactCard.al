/// <summary>
/// PageExtension ExtContactCard (ID 50020) extends Record Contact Card.
/// </summary>
pageextension 50020 "ExtContactCard" extends "Contact Card"
{
    //PromotedActionCategories = ',,,,Crear Fabricante';

    layout
    {
        addlast(General)
        {
            field("Extended Name"; "Extended Name")
            {
                ApplicationArea = All;
            }
            field("Adress 3"; "Adress 3")
            {
                ApplicationArea = All;
            }
            field(cos_extensiontelefono1; cos_extensiontelefono1)
            {
                ApplicationArea = All;
            }
            field(cos_extensiontelefono2; cos_extensiontelefono2)
            {
                ApplicationArea = All;
            }
            field("Phone No. 2"; "Phone No. 2")
            {
                ApplicationArea = All;
            }
            field("CRM Contact Code"; "CRM Contact Code")
            {
                ApplicationArea = All;
            }
            field("Customer Group Code"; "Customer Group Code")
            {
                ApplicationArea = All;
            }
            field("Area Manager"; "Area Manager")
            {
                ApplicationArea = All;
            }
        }
        addlast(Communication)
        {
            field(Detalles; Detalles)
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        modify(CreateCustomer)
        {
            trigger OnBeforeAction()
            begin

            end;
        }
        addlast(Processing)
        {
            action("Nuevo contacto persona")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = New;
                RunObject = Page "New Contact Person Card";
                RunPageView = where(Type = const(Person));
                RunPageMode = Create;
                Caption = 'New person contact';
            }
            action("Nuevo contacto compras")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = New;
                RunObject = Page "New Contact Purchase Card";
                RunPageView = where(Type = const(Company));
                RunPageMode = Create;
                Caption = 'New purchase contact';
            }
            action(CrearFabricante)
            {
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                PromotedIsBig = true;
                ApplicationArea = all;
                Caption = 'Create Manufacturer';

                trigger OnAction();
                var
                    MoehsManufacturerRec: record "Manufacturer Moehs";
                    //MoehsManufacturerPage: Page "Manufacturer Moehs List";
                    Text50020: Label 'Manufacturer cannot be created if the type is person.';
                    Text50021: Label 'The manufacturer has been created with contact details.';
                    Text50022: Label 'The manufacturer has been updated with contact information.';
                    ItemVendorMoehs: Record "Item Vendor Moehs";
                BEGIN
                    //Creación del Record para rellenar el tipo de fabricante
                    MoehsManufacturerRec.Init();


                    //ContactType = 0 --> Compañía; ContactType = 1 --> Persona
                    IF (Rec.Type.AsInteger() = 1) THEN
                        Message(Text50020)
                    ELSE BEGIN
                        IF MoehsManufacturerRec.Get(Rec."Company No.") then BEGIN
                            MoehsManufacturerRec.Code := Rec."Company No.";
                            MoehsManufacturerRec.Name := Rec."Company Name";
                            MoehsManufacturerRec.Address := Rec.Address;
                            MoehsManufacturerRec."Address 2" := Rec."Address 2";
                            MoehsManufacturerRec.City := Rec.City;
                            MoehsManufacturerRec."Phone No." := Rec."Phone No.";
                            MoehsManufacturerRec."Territory Code" := Rec."Territory Code";
                            MoehsManufacturerRec."Country/Region Code" := Rec."Country/Region Code";
                            MoehsManufacturerRec."New Post Code" := Rec."Post Code";
                            MoehsManufacturerRec.Modify(true);
                            //QUITAR CHECK FABRICANTE APROBADO EN ITEM VENDOR MOEHS LIST
                            ItemVendorMoehs.Reset();
                            ItemVendorMoehs.SetRange("Manufacturer Code", Rec."Company No.");
                            if ItemVendorMoehs.FindSet() then begin
                                repeat
                                    ItemVendorMoehs.Approved := false;
                                    ItemVendorMoehs.Modify();
                                until ItemVendorMoehs.Next() = 0;
                            end;
                            Message(Text50022)
                        END
                        ELSE BEGIN
                            MoehsManufacturerRec.Code := Rec."Company No.";
                            MoehsManufacturerRec.Name := Rec."Company Name";
                            MoehsManufacturerRec.Address := Rec.Address;
                            MoehsManufacturerRec."Address 2" := Rec."Address 2";
                            MoehsManufacturerRec.City := Rec.City;
                            MoehsManufacturerRec."Phone No." := Rec."Phone No.";
                            MoehsManufacturerRec."Territory Code" := Rec."Territory Code";
                            MoehsManufacturerRec."Country/Region Code" := Rec."Country/Region Code";
                            MoehsManufacturerRec."New Post Code" := Rec."Post Code";
                            MoehsManufacturerRec.Insert(true, true);
                            Message(Text50021)
                        END;
                    END;
                END;
            }
        }
    }
}