tableextension 50018 "ExtItemVariant" extends "Item Variant"
{
    fields
    {
        field(50000; "Moehs Description"; Text[250])
        {
            Caption = 'Moehs Description';
            DataClassification = ToBeClassified;
        }
        field(50005; "Container"; Option)
        {
            Caption = 'Container';
            OptionMembers = ,BAG,DRUM,"BIG BAG",CYLINDER,BOX,BULK,IBC;

        }
        field(50010; "Cdad. por envase"; Decimal)
        {
            Caption = 'Qty. per container';
            DataClassification = ToBeClassified;
        }
        field(50020; "Cod. Envase Pack"; Code[20])
        {
            Caption = 'Cód. Env. (Pack)';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = filter(Package));
        }
        field(50030; "Num. Env Pallet"; Integer)
        {
            Caption = 'Num. Env Pallet';
            DataClassification = ToBeClassified;
        }
        field(50040; "Cod. Envase Pallet"; Code[20])
        {
            Caption = 'Cód. Env. (Pallet)';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = filter(Pallet));
        }
        field(50050; "Etiquetas por envase"; Decimal)
        {
            Caption = 'Labels per container';
            DataClassification = ToBeClassified;
        }
        field(50060; "Etiquetas por embalaje"; Decimal)
        {
            Caption = 'Labels per packaging';
            DataClassification = ToBeClassified;
        }
        field(50070; "Dias calculo"; Integer)
        {
            Caption = 'Days Calculation Date re-Test';
            DataClassification = ToBeClassified;
        }
        field(50202; "Nº CAS"; Text[30])
        {
            Caption = 'Nº CAS';
            DataClassification = ToBeClassified;
        }
        field(50203; "Unidad de medida"; Code[30])
        {
            Caption = 'Unit of measure';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure".Code;
        }
    }
}
