/// <summary>
/// PageExtension ExtItemCard (ID 50001) extends Record Item Card.
/// </summary>
pageextension 50001 "ExtItemCard" extends "Item Card"
{
    layout
    {

        addafter(Description)
        {
            field(Tradename; Tradename)
            {
                ApplicationArea = Basic, Suite;
            }
            field("Chemical Name"; "Chemical Name")
            {
                ApplicationArea = Basic, Suite;
            }
        }
        addafter("Manufacturing Policy")
        {
            field("Production Structure No."; "Production Structure No.")
            {
                ApplicationArea = All;
            }

        }
        addafter("Base Unit of Measure")
        {
            field("Unit of Measure 2"; "Unit of Measure 2")
            {
                ApplicationArea = All;
            }
        }


        addlast(Item)
        {
            field("Gestionar con LIMS"; "Gestionar con LIMS")
            {
                ApplicationArea = Basic, Suite;
            }
            field("NO Muestreable"; "NO Muestreable")
            {
                ApplicationArea = Basic, Suite;
            }
            field("NO Picking"; "NO Picking")
            {
                ApplicationArea = Basic, Suite;
                visible = false;
            }
            field("Use Only Approved Manufact"; "Use Only Approved Manufact")
            {
                ApplicationArea = Basic, Suite;
            }
            field(Criticidad; Criticidad)
            {
                ApplicationArea = Basic, Suite;
            }
            field("Clasificación"; "Clasificación")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Clasificacion regulatoria"; "Clasificacion regulatoria")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Bulk"; Bulk)
            {
                ApplicationArea = Basic, Suite;
            }
            field("Seveso Inventory New"; "Seveso Inventory New")
            {
                ApplicationArea = All;
            }
            field("Nº CAS"; "Nº CAS")
            {
                ApplicationArea = All;
            }
            field("Nº ONU"; "Nº ONU")
            {
                ApplicationArea = All;
            }
            field("Nº REACH"; "Nº REACH")
            {
                ApplicationArea = All;
            }
            field(ADR; ADR)
            {
                ApplicationArea = All;
            }
            field("ADR Description"; "ADR Description")
            {
                ApplicationArea = All;
            }
            field("Storage Conditions"; "Storage Conditions")
            {
                ApplicationArea = All;
            }
            field("Descripción ADR etiquetas ENU"; "Descripción ADR etiquetas ENU")
            {
                ApplicationArea = All;
            }
            field("Lote BCN"; "Lote BCN")
            {
                ApplicationArea = All;
            }
            field(Tolerance; Tolerance)
            {
                ApplicationArea = All;
            }
            field(NDC; NDC)
            {
                ApplicationArea = All;
            }
            field("GTIN Code"; "GTIN Code")
            {
                ApplicationArea = All;
            }
            field("SSCC Code"; "SSCC Code")
            {
                ApplicationArea = All;
            }
            field("No costes"; "No costes")
            {
                ApplicationArea = all;
            }
        }
        addlast(content)
        {
            Group("Empresa MOEHS")
            {
                field("Moehs BCN"; "Moehs BCN")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Cantabra"; "Moehs Cantabra")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Catalana"; "Moehs Catalana")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Coprima"; "Coprima")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Benechim"; "Benechim")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Malta"; "Moehs Malta")
                {
                    ApplicationArea = Basic, Suite;
                }
                field("Moehs Ibérica, S.L."; "Moehs Ibérica, S.L.")
                {
                    ApplicationArea = Basic, Suite;
                }
            }
            //+Q17729 --> Q15932 FIN006 
            Group("Valoraciones")
            {
                field(PMIS; Rec.PMIS)
                {
                    ApplicationArea = All;
                }
                field(PMP; Rec.PMP)
                {
                    ApplicationArea = All;
                }
                field("PMIS date"; Rec."PMIS date")
                {
                    ApplicationArea = All;
                }
                field("PMP date"; Rec."PMP date")
                {
                    ApplicationArea = All;
                }
                field("PMIS last year"; Rec."PMIS last year")
                {
                    ApplicationArea = All;
                }
                field("PMP last year"; Rec."PMP last year")
                {
                    ApplicationArea = All;
                }
                field("Stock at January 1"; Rec."Stock at January 1")
                {
                    ApplicationArea = All;
                }
                field("Valuation last year"; Rec."Valuation last year")
                {
                    ApplicationArea = All;
                }
                field("Associated product"; Rec."Associated product")
                {
                    ApplicationArea = All;
                }
                field("Standard cost Moehs"; Rec."Standard cost Moehs")
                {
                    ApplicationArea = All;
                }
                field("DQO Coefficient"; Rec."DQO Coefficient")
                {
                    ApplicationArea = All;
                }
                field("Reference material"; Rec."Reference material")
                {
                    ApplicationArea = All;
                }
                // field(Factor; Rec.Factor)
                // {
                //     ApplicationArea = All;
                // }
                field("Standard Performance"; Rec."Standard Performance")
                {
                    ApplicationArea = All;
                }
                field("Standard Hourly Rate"; "Standard Hourly Rate")
                {
                    ApplicationArea = All;
                }
                field("Coste PA"; "Coste PA")
                {
                    ApplicationArea = All;
                }
            }
            //-Q17729 --> Q15932 FIN006 
        }

        modify(Blocked)
        {
            Editable = false;
        }

    }
    actions
    {
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast(Navigation_Item)
        {
            group(Intercompany)
            {
                action(CopiarProductoIntercompany)
                {
                    Caption = 'Copy Product between Companies';
                    Image = CopyItem;
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;
                    trigger OnAction();
                    begin
                        CopyItemIntercompany;
                    end;
                }
            }

            action("Cambiar bloqueado")
            {

                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                Visible = VisibleAdmin;
                Caption = 'Change locked';
                trigger OnAction();
                var
                    UserSetup: Record "User Setup";
                    ManufSetup: Record "Manufacturing Setup";
                    Text001: Label 'You are not authorized to lock/unlock products';
                begin
                    ManufSetup.Get();
                    UserSetup.get(UserId);
                    UserSetup.CalcFields(Departamento);
                    if UserSetup.Departamento <> ManufSetup."Admin Group" then
                        Error(Text001);
                    if Rec.Blocked = true then
                        Rec.Blocked := false
                    else
                        Rec.Blocked := true;
                end;
            }


        }
        addlast(processing)
        {

            action(ProductoProveedor)
            {
                Caption = 'Generate Product/Supplier List';
                Image = Report;
                ApplicationArea = All;

                trigger OnAction();
                var
                    reportItemVendor: Report "Listado Producto/Proveedor";
                begin
                    reportItemVendor.SetParameters(Rec."No.");
                    reportItemVendor.Run();
                end;
            }
            action("SEVESO")
            {
                ApplicationArea = Planning;
                Caption = 'SEVESO';
                Image = ItemGroup;
                RunObject = Page "Producto Seveso";
                RunPageLink = Item = field("No.");
            }


        }
        addfirst(Purchases)
        {
            action("Proveedores")
            {
                ApplicationArea = Planning;
                Caption = 'Vendors';
                Image = Vendor;
                RunObject = Page "Item Vendor Moehs Catalog";
                RunPageLink = "Item No." = field("No.");
            }
        }

        modify("Ven&dors")
        {
            Visible = false;
        }
        modify(CopiarProductoIntercompany)
        {
            Visible = VisibleAdmin;
        }
    }

    var
        VisibleAdmin: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
    begin
        ManufSetup.Get();
        if UserSetup.get(UserId) then begin
            UserSetup.CalcFields(Departamento);
            if UserSetup.Departamento = ManufSetup."Admin Group" then
                VisibleAdmin := true
            else
                VisibleAdmin := false;
        end;


    end;

    local procedure CopyItemIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        TXT50002: Label 'Process completed successfully';
    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.SetItemMOEHS("No.");
        Companies.SETTABLEVIEW(Company);
        IF Companies.RUNMODAL <> ACTION::LookupOK THEN BEGIN
            MESSAGE(TXT50002);
        END;
        CurrPage.UPDATE;
    end;
}
