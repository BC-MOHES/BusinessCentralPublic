page 50310 "Ficha producto coste"
{
    Caption = 'Ficha producto coste';
    SourceTable = "Cab. productos costes";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;



    layout
    {
        area(content)
        {

            group(General)
            {
                field(Item; Item)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'Producto';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Editable = FALSE;
                    Caption = 'Descripción';
                }

                group("Totales")
                {
                    field(Dec1; Dec1)
                    {
                        ApplicationArea = All;
                        Editable = false;
                        Caption = 'KG.Fabricad.';
                        ;
                    }

                    field(Dec2; Rec.Dec2)
                    {
                        Caption = 'KG.OP Acab.';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(Dec3; Rec.Dec3)
                    {
                        Caption = 'AuCons. Act.';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(Dec4; Rec.Dec4)
                    {
                        Caption = 'AuCons. Ant.';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(Dec5; Rec.Dec5)
                    {
                        Caption = 'Hor.A.Act.';
                        ApplicationArea = All;
                        Editable = false;
                    }
                    field(Dec6; Rec.Dec6)
                    {
                        Caption = 'Hor.A.Ant.';
                        ApplicationArea = All;
                        Editable = false;
                    }
                }

            }

            part(DetalleOP; DetalleOPProducto)
            {
                ApplicationArea = All;
                SubPageLink = Item = FIELD(Item);
            }
        }
    }





}