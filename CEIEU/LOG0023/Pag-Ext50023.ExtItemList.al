/// <summary>
/// PageExtension Ext Item List (ID 50023) extends Record Item List.
/// </summary>
pageextension 50023 "Ext Item List" extends "Item List"
{
    //Q15965 -
    layout
    {
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Source Record PK"), "Source Table No. Filter" = const(27), "Source No. Filter" = field("No.");
            }
        }

        addlast(Control1)
        {
            field("Nº CAS"; "Nº CAS")
            {
                ApplicationArea = All;
            }
            field("Gestionar con LIMS"; "Gestionar con LIMS")
            {
                ApplicationArea = All;
            }
            field("NO Muestreable"; "NO Muestreable")
            {
                ApplicationArea = All;
            }
            field("NO Picking"; "NO Picking")
            {
                ApplicationArea = All;
                visible = false;
            }
            field("Factor New"; "Factor New")
            {
                ApplicationArea = All;
            }
            field("Clasificación"; "Clasificación")
            {
                ApplicationArea = All;
            }
        }
    }
    //Q15965 +
    actions
    {
        addfirst(Action126)
        {
            action("Vista Criticidad Productos")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Product Criticality View';
                Image = ItemLines;
                RunObject = Page "Lista Criticidad Productos";
                Scope = Repeater;
            }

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
        // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
        addlast(Purchases)
        {

            action(AnalisiComprasMulti)
            {
                Caption = 'Purchasing Analysis (multi-company)';
                Image = AnalysisView;
                RunObject = Report "Análisis compras empresa";
                ApplicationArea = All;

            }
            action(AnalisiComprasEmpresa)
            {
                Caption = 'Purchasing Analysis (company)';
                Image = AnalysisView;
                RunObject = Report "Análisis compras multiempresa";
                ApplicationArea = All;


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

        addlast(processing)
        {
            action("Listado Stock por Lote")
            {
                ApplicationArea = Planning;
                Caption = 'Warehouse Stock Detail List';
                Image = Report;
                trigger OnAction();
                var
                    varReport: Report "Warehouse Stock Detail List";
                begin
                    varReport.SetParameters(Rec."No.");
                    varReport.Run();
                end;

            }
            action("Listado Stock Total por Almacén")
            {
                ApplicationArea = Planning;
                Caption = 'Warehouse Stock Detail List Total';
                Image = Report;
                trigger OnAction();
                var
                    varReport: Report "WH Stock Det. List Total";
                begin
                    varReport.Run();
                end;

            }
            action("Listado Stock Fecha Previa")
            {
                ApplicationArea = Planning;
                Caption = 'Inventory List previous date';
                Image = Report;
                trigger OnAction();
                var
                    varReport: Report "Inventory List previous date";
                begin
                    varReport.Run();
                end;

            }

            action("Pedido compra Moehs")
            {
                Image = Report;
                ApplicationArea = All;

                trigger OnAction();
                var
                    RepInv: Report "Inventory Purchase Orders MOEH";
                begin

                    RepInv.RunModal();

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

        modify("Ven&dors")
        {
            Visible = false;
        }

        addlast(navigation)
        {
            //Q18249 LOG0023
            action(DocumentText)
            {
                Caption = 'Documents texts';
                ApplicationArea = All;
                Image = Text;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Document Texts";
                RunPageLink = Type = const(Item), Code = field("No.");
            }
            action(Pictograms)
            {
                Caption = 'Item Pictograms';
                ApplicationArea = All;
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Item Pictograms";
                RunPageLink = Item = field("No.");
            }
            action(Frases)
            {
                Caption = 'Item H and P Phrases';
                ApplicationArea = All;
                Image = Picture;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Frases Ecologia/Producto";
                RunPageLink = ItemNo = field("No.");
            }
        }

    }

    local procedure CopyItemIntercompany()
    var
        Companies: Page 50216;
        Company: Record 2000000006;
        TXT50002: Label 'Process completed successfully';
        recItemList: record item;
    begin
        Company.RESET;
        Company.SETFILTER(Name, '<>%1', COMPANYNAME);

        recItemList.reset;
        CurrPage.SetSelectionFilter(recItemList);

        CLEAR(Companies);
        Companies.LOOKUPMODE(TRUE);
        Companies.EDITABLE(TRUE);
        Companies.setItemList(recItemList);
        Companies.SETTABLEVIEW(Company);
        IF Companies.RUNMODAL <> ACTION::LookupOK THEN BEGIN
            MESSAGE(TXT50002);
        END;
        CurrPage.UPDATE;
    end;
}
