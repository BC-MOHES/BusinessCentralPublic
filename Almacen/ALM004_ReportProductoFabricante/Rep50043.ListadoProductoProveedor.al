/// <summary>
/// Report Listado Producto/Proveedor (ID 50043).
/// </summary>
report 50043 "Listado Producto/Proveedor"
{
    DefaultLayout = Word;
    WordLayout = './MIGRACION NAV-BC/Almacen/ALM004_ReportProductoFabricante/ListadoProductoProveedor.docx';
    Caption = 'Vendor/Item List';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";
            //DataItemTableView = WHERE("No." = FILTER('M*' | 'S*'));

            column(CodPro; Item."No.")
            {
                IncludeCaption = true;
            }
            column(DesPro; Item.Description)
            {
                IncludeCaption = true;
            }
            column(Alias; Item."Search Description")
            {
            }
            column(NCAS; Item."Nº CAS")
            {
                IncludeCaption = true;
            }
            column(ProveedorCaption; ProveedorCaption)
            {

            }
            column(ApprovedCaption; ApprovedCaption)
            {

            }
            column(ManufCodCaption; ManufCodCaption)
            {

            }
            column(ManufNameCaption; ManufNameCaption)
            {

            }
            column(ManufAddrCaption; ManufAddrCaption)
            {

            }
            column(TitleCaption; TitleCaption)
            {

            }
            dataitem("Item Vendor Moehs"; "Item Vendor Moehs")
            {
                RequestFilterFields = "Vendor No.";
                DataItemLinkReference = Item;
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Vendor No.", "Item No.", "Variant Code", "Manufacturer Code")
                                    ORDER(Ascending);

                column(CodPRov; "Item Vendor Moehs"."Vendor No.")
                {
                    IncludeCaption = true;
                }
                column(DesProv; VendorDesc)
                {
                }
                column(Aprov; "Item Vendor Moehs".Approved)
                {
                    IncludeCaption = true;
                }

                dataitem("Manufacturer Moehs"; "Manufacturer Moehs")
                {
                    RequestFilterFields = Code;
                    DataItemLinkReference = "Item Vendor Moehs";
                    DataItemLink = Code = FIELD("Manufacturer Code");

                    column("CodFabricante"; "Manufacturer Moehs".Code)
                    {
                        IncludeCaption = true;
                    }
                    column("NombreFabricante"; "Manufacturer Moehs".Name)
                    {
                        IncludeCaption = true;
                    }
                    column("Dirección"; "Manufacturer Moehs".Address)
                    {
                        IncludeCaption = true;
                    }
                    column("Muestreable"; "Manufacturer Moehs".Blocked)
                    {
                        IncludeCaption = true;
                    }
                }


                trigger OnAfterGetRecord()
                begin
                    VendorDesc := '';
                    IF TBVendor.GET("Item Vendor Moehs"."Vendor No.") THEN BEGIN
                        VendorDesc := TBVendor.Name;
                    END
                end;

            }
            trigger OnAfterGetRecord()
            var
                ItemVendorMoehsRec: Record "Item Vendor Moehs";
            begin
                ItemVendorMoehsRec.Reset();
                ItemVendorMoehsRec.SetRange("Item No.", "No.");
                if not ItemVendorMoehsRec.FindFirst() then
                    CurrReport.Skip();
            end;

        }

    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
        trigger OnOpenPage()
        begin
            //Item.SetFilter("No.", '=%1', ItemNo);
        end;
    }

    labels
    {
    }

    var
        TBVendor: Record Vendor;
        VendorDesc: Text[100];
        ItemNo: Code[20];
        ProveedorCaption: TextConst ENU = 'Supplier number', ESP = 'Nº proveedor';
        ApprovedCaption: TextConst ENU = 'Approved', ESP = 'Aprobado';
        ManufCodCaption: TextConst ENU = 'Manufacturer code', ESP = 'Cód. Fabricante';
        ManufNameCaption: TextConst ENU = 'Manufacturer name', ESP = 'Nombre fabricante';
        ManufAddrCaption: TextConst ENU = 'Manufacturer address', ESP = 'Dir. Fabricante';
        TitleCaption: TextConst ENU = 'Product/Manufacturer list', ESP = 'Lista Producto/Fabricante';

    procedure SetParameters(recordId: Code[20])
    begin
        ItemNo := recordId;
    end;
}

