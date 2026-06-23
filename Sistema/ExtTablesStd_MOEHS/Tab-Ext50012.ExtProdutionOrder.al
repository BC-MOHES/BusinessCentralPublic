/// <summary>
/// TableExtension ExtProdutionOrder (ID 50012) extends Record Production Order.
/// </summary>
tableextension 50012 "ExtProdutionOrder" extends "Production Order"
{
    fields
    {
        field(50000; "Lot No."; Code[20])
        {
            Caption = 'Lot No.';
            DataClassification = ToBeClassified;
            Editable = true;
        }
        field(50002; "Traspaso consumos"; Boolean)
        {
            Caption = 'Consumption transfer';
            DataClassification = ToBeClassified;
        }
        field(50004; "Nº Partida"; Code[20])
        {
            Caption = 'Picking No.';
            DataClassification = ToBeClassified;

        }
        field(50006; "Verificado por"; Text[30])
        {
            Caption = 'Verified by';
            DataClassification = ToBeClassified;
        }
        field(50007; "Type of finish"; Code[20])
        {
            Caption = 'Type of finish';
            DataClassification = ToBeClassified;
            TableRelation = "Type Of Finish".Code;
            //Editable = false;
        }
        //Añadir campo NAV para indicar finalización 
        field(50010; "Fin Horas"; Boolean)
        {
            Caption = 'End Hours';
            DataClassification = ToBeClassified;
        }
        field(50011; "Fin Orden"; Boolean)
        {
            Caption = 'End Order';
            DataClassification = ToBeClassified;
        }
        field(50012; "Fin Mov"; Boolean)
        {
            Caption = 'End Mov';
            DataClassification = ToBeClassified;
        }

        //+Q17729 --> Q15932 FIN006 
        field(50019; "Reference material"; Code[20])
        {
            Caption = 'Reference material', Comment = 'Materia referencia';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }

        field(50020; Factor; Decimal)
        {
            Caption = 'Factor';
            DataClassification = ToBeClassified;
        }
        field(50021; "Standard Performance"; Decimal)
        {
            Caption = 'Standard Performance', Comment = 'Rendimiento Standard';
            DataClassification = ToBeClassified;
        }
        //-Q17729 --> Q15932 FIN006 

        field(51000; "Production Structure No."; Code[20])
        {
            Caption = 'Production Structure No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production Structure Header M";
        }
        field(51001; "Deletion Reason"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(51002; "Origin Production Order"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(51003; "Homologación"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Homologation';
        }

        //DTM --> Programa básculas y SITES
        field(51004; "Lote Finalizado"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Finished Lot';
        }
        field(51005; "Nº Lotes"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'No. of Lots';
        }

        //CAMPO ESTRUCTURA PRODUCCIÓN
        field(51006; "Order Structure Type"; Option)
        {
            OptionMembers = " ","Development Structure","Re-Bottling Structure","Manufacturing Structure","Bottling Structure","External Work Structure";
            FieldClass = FlowField;
            CalcFormula = lookup("Production Structure Header M"."Production Structure Type" where("No." = field("Production Structure No.")));
        }

        field(51007; "Order Structure Version"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(51008; "Lot No. Recap"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Production Order"."Lot No." where("No." = field("No.")));
        }
        field(51009; "Aprobado para eliminar"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Approved to delete';
        }
        field(51010; "Cambio estado"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Change Status';
        }
        //-->INC0000159
        field(51011; "Existe Consumo"; Boolean)
        {
            Caption = 'Exists Consumption';
            FieldClass = FlowField;
            CalcFormula = Exist("Item Ledger Entry" WHERE("Entry Type" = filter('Consumption'), "Document No." = field("No.")));
            Editable = False;
        }
        //<--INC0000159


        //+Q17729 --> Q15932 FIN006 
        modify("Source No.")
        {
            trigger OnAfterValidate()
            var
                Item: Record "Item";
            begin
                if Item.Get("Source No.") then begin
                    Rec."Reference material" := Item."Reference material";
                    if Item.Get(Item."Reference material") then begin
                        Rec.Factor := Item."Factor New";
                        Rec."Standard Performance" := Item."Standard Performance";
                    end;
                end;
            end;
        }
        //-Q17729 --> Q15932 FIN006 
    }

    trigger OnAfterInsert()
    begin
        "Nº Lotes" := 1;
    end;
}
