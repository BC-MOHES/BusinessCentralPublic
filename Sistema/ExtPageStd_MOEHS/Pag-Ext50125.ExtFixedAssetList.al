pageextension 50125 ExtFixedAssetList extends "Fixed Asset List"
{
    layout
    {
        addlast(Control1)
        {
            field(DepreciationStartingDate; FADepreciationBook."Depreciation Starting Date")
            {
                ApplicationArea = FixedAssets;
                Caption = 'Amortization start date';
                ShowMandatory = true;
                ToolTip = 'Specifies the date on which depreciation of the fixed asset starts.';

            }
            field(NumberOfDepreciationYears; FADepreciationBook."No. of Depreciation Years")
            {
                ApplicationArea = FixedAssets;
                Caption = 'Amortization years';
                ToolTip = 'Specifies the length of the depreciation period, expressed in years.';

            }

            field(DateOfFirstDepreciation; FAEntry."FA Posting Date")
            {
                ApplicationArea = FixedAssets;
                Caption = 'First amortization date';

            }
        }
    }
    actions
    {
        addlast(reporting)
        {
            action("Análisis MOEHS")
            {

                //Enabled = PrintEnable;
                Image = Print;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;
                PromotedOnly = true;
                Caption = 'MOEHS Analysis';

                trigger OnAction()
                var
                    RepAnalisis: Report "Analisis Activos Fijos MOEHS";
                    RepAnalisis2: Report "AF Coste Adquisicion";
                    GroupTotals: Option " ","FA Class","FA Subclass","FA Location","Main Asset","Global Dimension 1","Global Dimension 2","FA Posting Group";

                begin
                    // RepAnalisis.SetTotalFields(GroupTotals::"FA Posting Group", true, false, false);
                    // RepAnalisis.SetDateType('Fecha adquisición', '');
                    // RepAnalisis.SetPostingType('Coste', '', '');
                    // RepAnalisis.Run();
                    RepAnalisis2.Run();
                end;
            }
        }
    }
    var
        FADepreciationBook: record "FA Depreciation Book";
        FAEntry: record "FA Ledger Entry";

    trigger OnAfterGetRecord()
    begin
        FADepreciationBook.RESET;
        FADepreciationBook.SetRange("FA No.", Rec."No.");
        IF not FADepreciationBook.FindFirst then
            FADepreciationBook.init;

        FAEntry.reset;
        faentry.setrange("FA No.", rec."No.");
        FAEntry.setrange("FA Posting Type", FAEntry."FA Posting Type"::Depreciation);
        if not FAEntry.FindFirst() then
            FAEntry.init;
    end;
}
