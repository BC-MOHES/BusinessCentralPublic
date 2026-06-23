page 50104 "Recepciones 3"
{
    // 006 VCC 18.01.19 Añadir campo "Nº Etiquetas LIMS".
    // 194 15.07.20 VCC: Fabricante y Estado fabricate en recepciones almacén (escritorio y tablet).
    // 224 20.11.20 VCC: Corrección Recepciones Tablets, solucionar recepciones con más de una línea y parciales. Añadir filtro en la page.

    Caption = 'Data Validation';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = 7317;
    SourceTableView = WHERE("Qty. to Receive (Base)" = FILTER(<> 0));

    layout
    {
        area(content)
        {
            field(PedidoNo; "Source No.")
            {
                Caption = 'Order No.';
                Style = Strong;
                StyleExpr = TRUE;
                ApplicationArea = All;
            }
            repeater(Group)
            {
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                }
                field(Fabricante; g_codFabricante)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Nombre fabricante"; g_txtNombreFabricante)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Estado fabricante"; g_optEstadoFabricante)
                {
                    Editable = false;
                    ApplicationArea = All;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                }
                field("Qty. to Receive"; "Qty. to Receive")
                {
                    ApplicationArea = All;
                }
                field("Qty. Received"; "Qty. Received")
                {
                    ApplicationArea = All;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    ApplicationArea = All;
                }
                field("No. de Unidades"; "No. de Unidades")
                {

                    Editable = false;
                    ApplicationArea = All;
                }
                field("No. Etiquetas LIMS"; "No. Etiquetas LIMS")
                {

                    Editable = false;
                    ApplicationArea = All;
                }
                field(Envases; Envases)
                {
                    Caption = 'Containers to receive';
                    Editable = false;
                    ApplicationArea = All;
                }
                field(Pallets; Pallets)
                {
                    Caption = 'Pallets to receive';
                    Editable = false;
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        PurchaseLine: Record 39;
        ItemVendor: Record "Item Vendor Moehs";
        ManufMoehs: Record "Manufacturer Moehs";
    begin
        //-194
        g_codFabricante := '';
        g_txtNombreFabricante := '';
        g_optEstadoFabricante := g_optEstadoFabricante::" ";
        IF "Source Document" = "Source Document"::"Purchase Order" THEN BEGIN
            IF PurchaseLine.GET(PurchaseLine."Document Type"::Order, "Source No.", "Source Line No.") THEN BEGIN
                g_codFabricante := PurchaseLine."Manufacturer Code";
                ItemVendor.RESET;
                ItemVendor.SETRANGE("Vendor No.", PurchaseLine."Buy-from Vendor No.");
                ItemVendor.SETRANGE("Item No.", PurchaseLine."No.");
                ItemVendor.SETRANGE("Manufacturer Code", PurchaseLine."Manufacturer Code");
                IF ItemVendor.FINDFIRST THEN BEGIN
                    if ManufMoehs.get(PurchaseLine."Manufacturer Code") then
                        g_txtNombreFabricante := ManufMoehs.Name;
                    g_optEstadoFabricante := ItemVendor."Manufacturer Status";
                END;
            END;
        END;
        //+194
    end;

    var
        Envases: Integer;
        Pallets: Integer;
        g_codFabricante: Code[20];
        g_txtNombreFabricante: Text[50];
        g_optEstadoFabricante: Option " ","Fabricante Aprobado","En Homologación",Bloqueado,Rechazado,"Muestras I+D";

    procedure SetEnvases(LocEnvases: Integer)
    begin
        Envases := LocEnvases;
    end;

    procedure SetPallets(LocPallets: Integer)
    begin
        Pallets := LocPallets;
    end;
}

