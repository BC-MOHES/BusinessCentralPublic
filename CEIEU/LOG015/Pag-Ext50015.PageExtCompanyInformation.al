// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

/// <summary>
/// PageExtension "PageExt_CompanyInformation" (ID 50015) extends Record Company Information.
/// </summary>
pageextension 50015 PageExt_CompanyInformation extends "Company Information"
{
    layout
    {
        addlast("General")
        {
            field("Extended Address"; "Extended Address")
            {
                ApplicationArea = All;
            }
            field(SelloEmpresa; SelloEmpresa)
            {
                ApplicationArea = All;
                ToolTip = 'Es la imagen de sello de la empresa, utilizada a pie de pagina de las facturas, reports, etc.';
            }
            field(SelloEmpresaSinApoderado; SelloEmpresaSinApoderado)
            {
                ApplicationArea = All;
            }
            //+Q15936 ALM018
            field("Apply master synchronization"; Rec."Apply master synchronization")
            {
                ApplicationArea = All;
            }
            //-Q15936 ALM018
            //Q15945 -
            field("Registro mercantil"; "Registro mercantil")
            {
                ApplicationArea = All;
            }
            //Q15945 +
            field("Intrastat Area"; "Intrastat Area")
            {
                ApplicationArea = all;
            }
            field("Alias LIMS"; "Alias LIMS")
            {
                ApplicationArea = All;
            }
            field("Impr. Obligatoria Recepciones"; "Impr. Obligatoria Recepciones")
            {
                ApplicationArea = All;
            }
            field("Lotes Especiales"; "Lotes Especiales")
            {
                ApplicationArea = All;
            }
            field(Master; Master)
            {
                ApplicationArea = All;
            }
            field("Muestreo Check Cantabria"; "Muestreo Check Cantabria")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Empresa I+D N ew"; "Empresa I+D New")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Saltar aprobacion estructuras"; "Saltar aprobacion estructuras")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(GTIN; GTIN)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(SSCC; SSCC)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Gestión con código de barras"; "Gestión con código de barras")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Control QR"; "Control QR")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Registration Number"; "Registration Number")
            {
                ApplicationArea = All;
            }
            field("Consumos Automaticos Envasado"; "Consumos Automaticos Envasado")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Verificación Producto Partida"; "Verificación Producto Partida")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Nuevo Formato Bartender"; "Nuevo Formato Bartender")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Salidas sin variantes"; "Salidas sin variantes")
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(NewLogo; NewLogo)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(ActivarNewLogo; ActivarNewLogo)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(HorasPendientes; HorasPendientes)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(EtiquetasMuestra; EtiquetasMuestra)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field(ReMuestreo; ReMuestreo)
            {
                ApplicationArea = All;
                Visible = BoolVisibility;
            }
            field("Código XRT"; Rec."Código XRT")
            {
                ApplicationArea = All;
            }
        }
        addlast(Communication)
        {
            field("Interface Company Code"; "Interface Company Code")
            {
                ApplicationArea = All;
            }
            field("Comunitation Name"; "Comunitation Name")
            {
                ApplicationArea = All;
            }
            field("Com. Name 2"; "Com. Name 2")
            {
                ApplicationArea = All;
            }
            field("Com. Address"; "Com. Address")
            {
                ApplicationArea = All;
            }
            field("Com. Address 2"; "Com. Address 2")
            {
                ApplicationArea = All;
            }
            field("Com. Post Code"; "Com. Post Code")
            {
                ApplicationArea = All;
            }
            field("Com.City"; "Com.City")
            {
                ApplicationArea = All;
            }
            field("Com. Country/Region Code"; "Com. Country/Region Code")
            {
                ApplicationArea = All;
            }
            field("Com. County"; "Com. County")
            {
                ApplicationArea = All;
            }

        }
        //Q18014 -
        addfirst(factboxes)
        {
            part(CDCDocumentFiles; "CDC Document Files Factbox")
            {
                ApplicationArea = All;
                AccessByPermission = tabledata "CDC Record ID Tree" = R;
                ShowFilter = false;
                Visible = true;
                SubPageLink = "Find Documents Using" = const("Document Reference"), "Source Table No. Filter" = const(79), "Source No. Filter" = field(Name);
            }
        }
        //Q18014 +   
        modify(Picture)
        {
            Visible = BoolVisibility;
        }
    }

    actions
    {
    }

    var
        BoolVisibility: Boolean;

    trigger OnOpenPage()
    var
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
        GroupMember: Record "User Setup";
    begin
        ManufSetup.Get();
        GroupMember.Reset();
        GroupMember.SetRange(Departamento, ManufSetup."IT Group");
        GroupMember.SetRange("User ID", UserId);
        if GroupMember.FindFirst() then
            BoolVisibility := true
        else
            BoolVisibility := false;


    end;

}