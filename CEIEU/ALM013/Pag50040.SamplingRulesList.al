page 50040 "Sampling Rules List"
{
    //Q17183 FR
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Sampling Rules";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                //ALM016 -
                field(SinglePackage; Rec.SinglePackage)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Standard; Rec.Standard)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(TotalPackage; Rec.TotalPackage)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                //ALM016 +
                field(SamplingRule; SamplingRule)
                {
                    ApplicationArea = All;
                }
                field(PackagesQC; PackagesQC)
                {
                    ApplicationArea = All;
                }
            }
        }

    }
}
