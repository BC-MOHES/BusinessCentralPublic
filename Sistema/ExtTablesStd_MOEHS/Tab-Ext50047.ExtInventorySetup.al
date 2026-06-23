tableextension 50047 "ExtInventorySetup" extends "Inventory Setup"
{
    fields
    {

        field(50050; "Nº serie reimpresión etiquetas"; Code[10])
        {
            Caption = 'Serial number reprint labels';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50051; "Email destino pedido preparado"; Text[250])
        {
            Caption = 'Email destination prepared order';
            DataClassification = ToBeClassified;
        }
        field(50052; "Categoría Manuales"; Code[20])
        {
            Caption = 'Category Manuals';
            DataClassification = ToBeClassified;
            TableRelation = "CDC Document Category".Code;
        }


    }
}