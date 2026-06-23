report 50037 "Product Type List Detail"
{
    DefaultLayout = RDLC;
    RDLCLayout = './MIGRACION NAV-BC/Ventas/VEN002_Reports/ProductTypeListDetail.rdl';
    Caption = 'Product Type List Detail';

    dataset
    {
        dataitem("Tipo Producto"; 50000)
        {
            column(Cod_Prod; "Tipo Producto"."Item No.")
            {
                IncludeCaption = true;
            }
            column(Type; "Tipo Producto"."Item Type")
            {
                IncludeCaption = true;
            }
            column(Comment; "Tipo Producto".Comment)
            {
                IncludeCaption = true;
            }
            column(Cod_Cli; "Tipo Producto"."Código cliente")
            {
                IncludeCaption = true;
            }
            column(Planta; "Tipo Producto".Planta)
            {
                IncludeCaption = true;
            }
            dataitem("Item"; 27)
            {
                DataItemLink = "No." = FIELD("Item No.");
                column(Prod_Desc; Item.Description)
                {
                    IncludeCaption = true;
                }
            }
            dataitem("Customer"; 18)
            {
                DataItemLink = "No." = FIELD("Código cliente");
                column(Cli_Desc; Customer.Name)
                {
                    IncludeCaption = true;
                }
                column(DT_No; DT_ItemNo)
                {
                }
                column(DT_IDesc; DT_ItemDesc)
                {
                }
                column(DT_Cust; DT_CustNo)
                {
                }
                column(DT_CDesc; DT_CustDesc)
                {
                }
                column(DT_Type; DT_ItemType)
                {
                }
                column(DT_Com; DT_Comment)
                {
                }
                column(DT_Plan; DT_Plant)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    DT_ItemNo := "Tipo Producto"."Item No.";
                    DT_ItemDesc := Item.Description;
                    DT_CustNo := "Tipo Producto"."Código cliente";
                    DT_CustDesc := Customer.Name;
                    DT_ItemType := "Tipo Producto"."Item Type";
                    DT_Comment := "Tipo Producto".Comment;
                    DT_Plant := "Tipo Producto".Planta;
                end;
            }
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
    }

    labels
    {
    }

    var
        DT_ItemNo: Code[20];
        DT_ItemDesc: Text[50];
        DT_CustNo: Code[20];
        DT_CustDesc: Text[50];
        DT_ItemType: Text[20];
        DT_Comment: Text[50];
        DT_Plant: Text[30];
}

