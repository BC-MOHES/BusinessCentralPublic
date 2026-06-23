
/// <summary>
/// Page Cabecera_Administración (ID 50231).
/// </summary>
page 50231 "Cabecera_Administración"
{
    Caption = 'Header_Administration';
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
        hdl1Txt: Label '<qualifier>Bienvenida</qualifier><payload>Bienvenido/a al panel de <emphasize> Administración </emphasize>.</payload>';
        hdl2Txt: Label '<qualifier>Bienvenida</qualifier><payload>Que tengas un buen dia <emphasize></emphasize>.</payload>';
        hdl3Txt: Label '<qualifier>Bienvenida</qualifier><payload>Bienvenido/a al panel de <emphasize> Administración </emphasize>.</payload>';
        hdl4Txt: Label '<qualifier>Bienvenida</qualifier><payload>Que tengas un buen dia <emphasize></emphasize>.</payload>';
        hdl5Txt: Label '<qualifier>Bienvenida</qualifier><payload>Estos son los <emphasize> Pedidos de Compra</emphasize>.</payload>';
}