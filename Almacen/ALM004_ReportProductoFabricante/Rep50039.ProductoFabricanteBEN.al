report 50039 "Producto/Fabricante BEN"
{
    DefaultLayout = rdlc;
    // WordLayout = './MIGRACION NAV-BC/Almacen/ALM004_ReportProductoFabricante/ListadoProductoFabricante.docx';
    RDLCLayout = './MIGRACION NAV-BC/Almacen/ALM004_ReportProductoFabricante/ListadoProductoFabricante.rdl';
    Caption = 'Manufacturer/Item List BENECHIM';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    //-->INC0000170
    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.";
            //DataItemTableView = WHERE("No." = FILTER('B*'));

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
            column(ClasificacionRegulatoria; Item."Clasificacion regulatoria")
            {

            }
            column(ClasificacionRegulatoriaCaption; ClasificacionRegulatoriaCaption)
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
            column(ItemCodeCaption; ItemCodeCaption)
            {

            }
            column(NCASCaption; NCASCaption)
            {

            }
            column(CriticidadCaption; CriticidadCaption)
            {

            }
            column(ClasRegulCaption; ClasRegulCaption)
            {

            }
            column(ItemNameCaption; ItemNameCaption)
            {

            }
            column(TitleCaption; TitleCaption)
            {

            }
            column(TitleCaption2; TitleCaption2)
            {

            }
            column(YearLabel; YearLabel)
            {

            }
            column(EmpresaCaption; EmpresaCaption)
            {

            }
            column(CalidadCaption; CalidadCaption)
            {

            }
            column(PaisCaption; PaisCaption)
            {

            }
            column(TodayFormatted; Format(Today, 0, 4))
            {
            }
            column(CurrReportPAGENOCaption; CurrReportPAGENOCaptionLbl)
            {
            }
            dataitem("Item Vendor Moehs"; "Item Vendor Moehs")
            {
                RequestFilterFields = "Manufacturer Code";
                DataItemLinkReference = Item;
                DataItemLink = "Item No." = FIELD("No.");
                DataItemTableView = SORTING("Item No.", "Variant Code", "Manufacturer Code")
                                    ORDER(Ascending) where("Manufacturer Status" = filter('Fabricante Aprobado'));

                column(CodFabricante; "Item Vendor Moehs"."Manufacturer Code")
                {
                    IncludeCaption = true;
                }
                column("NombreFabricante"; "Item Vendor Moehs"."Manufacturer Name")
                {
                    IncludeCaption = true;
                }
                column("DirecciónFabricante"; "Item Vendor Moehs"."Manufacturer Address")
                {
                    IncludeCaption = true;
                }
                column("CiudadFabricante"; "Item Vendor Moehs"."Manufacturer City")
                {
                    IncludeCaption = true;
                }
                column("EstadoFabricante"; "Item Vendor Moehs"."Manufacturer Status")
                {
                    IncludeCaption = true;
                }
                column(LabelCriticidad; LabelCriticidad)
                {

                }
                column(DireccionFabricanteFinal; DireccionFabricanteFinal)
                {

                }
                column(PaisFabricante; PaisFabricante)
                {

                }

                trigger OnAfterGetRecord()
                var
                    ItemVendorMoehsRec: Record "Item Vendor Moehs";
                    Fabricante: Record "Manufacturer Moehs";
                begin
                    LabelCriticidad := '';
                    "Item Vendor Moehs".CalcFields(Criticidad);

                    if "Item Vendor Moehs".Criticidad = "Item Vendor Moehs".Criticidad::"Crítico" then
                        LabelCriticidad := 'C'
                    else begin
                        if "Item Vendor Moehs".Criticidad = "Item Vendor Moehs".Criticidad::"No Crítico" then
                            LabelCriticidad := 'NC'
                        else begin
                            if "Item Vendor Moehs".Criticidad = "Item Vendor Moehs".Criticidad::"No Crítico Evaluable" then
                                LabelCriticidad := 'NCE';
                        end;
                    end;

                    DireccionFabricanteFinal := "Item Vendor Moehs"."Manufacturer Address" + ', ' + "Item Vendor Moehs"."Manufacturer City";
                    Fabricante.Reset();
                    if Fabricante.Get("Item Vendor Moehs"."Manufacturer Code") then begin
                        PaisFabricante := Fabricante."Country/Region Code";
                    end;
                end;




            }
            trigger OnAfterGetRecord()
            var
                ItemVendorMoehsRec: Record "Item Vendor Moehs";
            begin
                if Item.BENECHIM then begin
                    if Item."Clasificación" = Item."Clasificación"::MP then begin
                        YearLabel := Date2DMY(Today, 3);
                        ItemVendorMoehsRec.Reset();
                        ItemVendorMoehsRec.SetRange("Item No.", "No.");
                        ItemVendorMoehsRec.SetRange("Manufacturer Status", ItemVendorMoehsRec."Manufacturer Status"::"Fabricante Aprobado");
                        if not ItemVendorMoehsRec.FindFirst() then
                            CurrReport.Skip();


                    end
                    else
                        CurrReport.Skip();
                end
                else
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
        ProveedorCaption: Label 'Supplier number';
        ApprovedCaption: Label 'Approved';
        ManufCodCaption: Label 'Manufacturer code';
        ManufNameCaption: Label 'Manufacturer name';
        ManufAddrCaption: Label 'Manufacturer address';
        ItemNameCaption: Label 'Item Name';
        ClasRegulCaption: Label 'Regulatory Classif.';
        CriticidadCaption: Label 'Crit.';
        NCASCaption: Label 'CAS NUM';
        ItemCodeCaption: Label 'Product Code';
        TitleCaption: Label 'LIST OF APPROVED MANUFACTURERS FOR THE YEAR';
        TitleCaption2: Label '(SOP-0115)';
        EmpresaCaption: Label 'MOEHS IBERICA S.L.';
        CalidadCaption: Label 'Quality Assurance';
        PaisCaption: Label 'Country';
        ClasificacionRegulatoriaCaption: Label 'Regulatory Classification';
        CurrReportPAGENOCaptionLbl: Label 'Page ';
        LabelCriticidad: Text;
        DireccionFabricanteFinal: Text[500];
        PaisFabricante: Code[50];
        YearLabel: Integer;

    procedure SetParameters(recordId: Code[20])
    begin
        ItemNo := recordId;
    end;
}

