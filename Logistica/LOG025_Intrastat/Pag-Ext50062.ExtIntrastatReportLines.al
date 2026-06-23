namespace Moehs_MigracionBC.Moehs_MigracionBC;

using Microsoft.Inventory.Intrastat;

pageextension 50062 ExtIntrastatReportLines extends "Intrastat Report Lines"
{
    layout
    {
        addlast(Control1)
        {
            field("VAT Registration No."; "VAT Registration No.")
            {
                Caption = 'VAT Registration No"';
                ApplicationArea = All;
            }
        }
    }
}
