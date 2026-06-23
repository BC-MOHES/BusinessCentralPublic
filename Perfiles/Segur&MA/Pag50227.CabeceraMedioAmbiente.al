
/// <summary>
/// Page "Cabecera_MedioAmbiente" (ID 50227).
/// </summary>
page 50227 Cabecera_MedioAmbiente
{
    Caption = 'Environment_Header';
    PageType = HeadlinePart;

    layout
    {
        area(content)
        {
            group(Control1)
            {
                ShowCaption = false;
                Visible = UserGreetingVisible;
                field(GreetingText; RCHeadlinesPageCommon.GetGreetingText())
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Greeting headline';
                    Editable = false;
                }
            }
            group(Control2)
            {
                ShowCaption = false;
                Visible = DefaultFieldsVisible;
                field(DocumentationText; RCHeadlinesPageCommon.GetDocumentationText())
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Documentation headline';
                    DrillDown = true;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        HyperLink(RCHeadlinesPageCommon.DocumentationUrlTxt());
                    end;
                }
            }
            field(Headline1; hdl1Txt)
            {

            }
            field(Headline2; hdl2Txt)
            {

            }
            field(Headline3; hdl3Txt)
            {

            }
            field(Headline4; hdl4Txt)
            {

            }

            field(Headline5; hdl5Txt)
            {
                trigger OnDrillDown()
                var
                    DrillDownURLTxt: Label 'http://localhost:8080/BC190/?tenant=default&sk=395194cd-41a5-4128-b987-71d11004e9a8&node=0000c362-9d23-0000-0c38-fe00836bd2d2&page=9307&company=CRONUS%20Espa%C3%B1a%20S.A.&dc=0&bookmark=29%3bJgAAAACLAQAAAAJ7BjEAMAA0ADAAMAAx', Locked = True;
                begin
                    Hyperlink(DrillDownURLTxt)
                end;
            }

        }
    }

    trigger OnOpenPage()
    begin
        RCHeadlinesPageCommon.HeadlineOnOpenPage(Page::"Headline RC Project Manager");
        DefaultFieldsVisible := RCHeadlinesPageCommon.AreDefaultFieldsVisible();
        UserGreetingVisible := RCHeadlinesPageCommon.IsUserGreetingVisible();
    end;

    var
        [InDataSet]
        DefaultFieldsVisible: Boolean;
        [InDataSet]
        UserGreetingVisible: Boolean;
        RCHeadlinesPageCommon: Codeunit "RC Headlines Page Common";

    var
        hdl1Txt: Label '<qualifier>Welcome</qualifier><payload>Welcome to the panel of <emphasize> Enviroment </emphasize>.</payload>';
        hdl2Txt: Label '<qualifier>Welcome</qualifier><payload>Have a good day <emphasize></emphasize>.</payload>';
        hdl3Txt: Label '<qualifier>Welcome</qualifier><payload>Welcome to the panel of <emphasize> Enviroment </emphasize>.</payload>';
        hdl4Txt: Label '<qualifier>Welcome</qualifier><payload>Have a good day <emphasize></emphasize>.</payload>';
        hdl5Txt: Label '<qualifier>Welcome</qualifier><payload>These are <emphasize> Enviroment orders</emphasize>.</payload>';
}

