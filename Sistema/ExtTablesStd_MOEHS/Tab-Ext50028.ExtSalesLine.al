tableextension 50028 "ExtSales Line" extends "Sales Line"
{
    fields
    {
        field(50000; "Item Type"; Text[20])
        {
            Caption = 'Item Type';
            DataClassification = ToBeClassified;
            // DTM 25-02-2022 - LOG0016
            TableRelation = "Tipo  Producto"."Item Type" WHERE("Item No." = field("No."), "Código Cliente" = field("Sell-to Customer No."), Planta = field("Order Company Target"));

            trigger OnValidate()
            var
                int_position_slash: Integer; //position of first appearance of slash character in "Description Item Type" field
            begin
                CalcFields("Calc. Description Item Type");

                if (Text.StrLen("Calc. Description Item Type") > 0) then begin
                    int_position_slash := StrPos("Calc. Description Item Type", '/');
                    if (int_position_slash <> 0) then begin
                        "Finish Type" := CopyStr("Calc. Description Item Type", int_position_slash + 1, 2);
                    end;
                end;
            end;
        }
        field(50001; "Order Company Target"; Text[30])
        {
            Caption = 'Order Company Target';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Order Company Target" where("No." = field("Document No."), "Document Type" = field("Document Type")));
        }
        field(50005; "Importe Seguro (Divisa)"; Decimal)
        {
            Caption = 'Importe Seguro (Divisa)';
            DataClassification = ToBeClassified;
        }
        field(50006; "Description Item Type"; Text[50]) //DTM este campo se deberia quitar pero no deja porque el siguiente campo es el calculado 
        {
            Caption = 'Description Item Type';
            DataClassification = ToBeClassified;
        }

        field(50007; "Calc. Description Item Type"; Text[50])
        {
            Caption = 'Description Item Type';
            FieldClass = FlowField;
            CalcFormula = Lookup("Tipo  Producto".Comment WHERE("Item No." = field("No."), "Código Cliente" = field("Sell-to Customer No."), "Item Type" = Field("Item Type"), Planta = field("Order Company Target")));

        }
        field(50094; "Return Qty."; Decimal)
        {
            Caption = 'Return Qty.';
            DataClassification = ToBeClassified;
        }
        field(50500; "Tipo Oferta"; Option)
        {
            Caption = 'Quote Type';
            DataClassification = ToBeClassified;
            OptionMembers = Informativa,Vinculante;
        }
        field(50600; "Area Manager"; Code[10])
        {
            Caption = 'Area Manager';
            DataClassification = ToBeClassified;
        }
        field(50700; Status; Option)
        {
            Caption = 'Status';
            //NAV17  FieldClass = FlowField; 
            //NAV17  CalcFormula = Lookup("Sales Header".Status WHERE (Document Type=FIELD(Document Type),No.=FIELD(Document No.)));
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(50800; "Status order"; Code[10])
        {
            Caption = 'Status order';
            DataClassification = ToBeClassified;
        }
        field(58002; "Salesperson Code"; Code[10])
        {
            Caption = 'Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58003; "% Commission Salesperson"; Decimal)
        {
            Caption = '% Commission Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58004; "Amount Com. Salesperson"; Decimal)
        {
            Caption = 'Amount Com. Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58005; "2nd Salesperson Code"; Code[10])
        {
            Caption = '2nd Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58006; "% Commission 2nd Salesperson"; Decimal)
        {
            Caption = '% Commission 2nd Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58007; "Amount Com. 2nd Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 2nd Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58008; "3rt Salesperson Code"; Code[10])
        {
            Caption = '3rt Salesperson Code';
            DataClassification = ToBeClassified;
        }
        field(58009; "% Commission 3rt Salesperson"; Decimal)
        {
            Caption = '% Commission 3rt Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58010; "Amount Com. 3rt Salesperson"; Decimal)
        {
            Caption = 'Amount Com. 3rt Salesperson';
            DataClassification = ToBeClassified;
        }
        field(58011; "Packing List No."; Code[20])
        {
            Caption = 'Packing List No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Cab. Pre-Packing List"."Nº Prepacking" where("Tipo Registro" = const("Cab. Packing List"), "Nº Pedido" = field("Document No.")));
        }
        field(58012; "Packing List No. Invoice"; Code[20])
        {
            Caption = 'Packing List No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Cab. Pre-Packing List"."Nº Prepacking" where("Tipo Registro" = const("Cab. Packing List"), "Nº Pedido" = field("Nº Pedido Invoice")));

        }
        field(58013; "Nº Pedido Invoice"; Code[20])
        {
            Caption = 'Invoice Order No.';
            FieldClass = FlowField;
            //CalcFormula = lookup("Sales Shipment Header"."Order No." where("No." = field("Shipment No.")));
            CalcFormula = lookup("Sales Header"."Nº pedido" where("No." = field("Document No.")));

        }
        field(50095; "Finish Type"; Text[2])
        {
            Caption = 'Finish Type from Item Description Type';
            DataClassification = ToBeClassified;
            // DTM LOG016
            Editable = false;
        }
        field(50100; "Pallet Code"; Code[20])
        {
            Caption = 'Pallet Code';
            DataClassification = ToBeClassified;
            TableRelation = "Tipos de Envase"."Código" where(Clase = filter(Pallet));
        }
        field(50105; "SSCC Code"; Code[20])
        {
            Caption = 'SSCC Code';
            DataClassification = ToBeClassified;
        }
        modify("No.")
        {
            trigger OnAfterValidate()
            var
                SalesHeader: Record "Sales Header";
                CommissionsItemCustomer: Record "Commissions Item/Customer";
                SalespersonPurchaser: Record "Salesperson/Purchaser";
                Item: Record Item;
                VarSSCC: Code[20];
                MyInteger: Integer;
            begin
                //+Q17181 FIN005
                if Rec.Type = Rec.Type::Item then begin
                    if SalesHeader.Get(Rec."Document Type", Rec."Document No.") then begin
                        Rec."Salesperson Code" := SalesHeader."Salesperson Code";
                        Rec."2nd Salesperson Code" := SalesHeader."2nd Salesperson Code";
                        Rec."3rt Salesperson Code" := SalesHeader."3rt Salesperson Code";
                        if Item.get("No.") then begin
                            if Item.ADR <> Item.ADR::" " then begin
                                SalesHeader."Producto ADR" := true;
                                SalesHeader.Modify();
                            end;

                            Item."SSCC Code" := IncStr(Item."SSCC Code");
                            Item.Modify();
                            if Rec."No." <> xRec."No." then begin
                                Rec."SSCC Code" := Item."SSCC Code";
                            end
                            else begin
                                if Rec."SSCC Code" <> '' then
                                    Rec."SSCC Code" := Item."SSCC Code";
                            end;


                        end;
                    end;

                    if Rec."Salesperson Code" <> '' then begin
                        CommissionsItemCustomer.Reset();
                        CommissionsItemCustomer.SetRange("Salesperson Code", Rec."Salesperson Code");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                        CommissionsItemCustomer.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                        CommissionsItemCustomer.SetRange("Item No.", Rec."No.");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission Salesperson" := CommissionsItemCustomer."% Commission";
                        if Rec."% Commission Salesperson" = 0 then begin
                            if SalespersonPurchaser.Get(Rec."Salesperson Code") then
                                Rec."% Commission Salesperson" := SalespersonPurchaser."Commission %";
                        end;
                    end;

                    if Rec."2nd Salesperson Code" <> '' then begin
                        CommissionsItemCustomer.Reset();
                        CommissionsItemCustomer.SetRange("Salesperson Code", Rec."2nd Salesperson Code");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission 2nd Salesperson" := CommissionsItemCustomer."% Commission";
                        CommissionsItemCustomer.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission 2nd Salesperson" := CommissionsItemCustomer."% Commission";
                        CommissionsItemCustomer.SetRange("Item No.", Rec."No.");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission 2nd Salesperson" := CommissionsItemCustomer."% Commission";
                        if Rec."% Commission 2nd Salesperson" = 0 then begin
                            if SalespersonPurchaser.Get(Rec."2nd Salesperson Code") then
                                Rec."% Commission 2nd Salesperson" := SalespersonPurchaser."Commission %";
                        end
                    end;

                    if Rec."3rt Salesperson Code" <> '' then begin
                        CommissionsItemCustomer.Reset();
                        CommissionsItemCustomer.SetRange("Salesperson Code", Rec."3rt Salesperson Code");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission 3rt Salesperson" := CommissionsItemCustomer."% Commission";
                        CommissionsItemCustomer.SetRange("Customer No.", Rec."Sell-to Customer No.");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission 3rt Salesperson" := CommissionsItemCustomer."% Commission";
                        CommissionsItemCustomer.SetRange("Item No.", Rec."No.");
                        if CommissionsItemCustomer.FindFirst() then
                            Rec."% Commission 3rt Salesperson" := CommissionsItemCustomer."% Commission";
                        if Rec."% Commission 3rt Salesperson" = 0 then begin
                            if SalespersonPurchaser.Get(Rec."3rt Salesperson Code") then
                                Rec."% Commission 3rt Salesperson" := SalespersonPurchaser."Commission %";
                        end;
                    end;




                end;
                //-Q17181 FIN005
            end;

        }
    }
    trigger OnBeforeInsert()
    var
        SalesHeader: Record "Sales Header";
    begin
        //+Q17181 FIN005

        SalesHeader.Reset;
        if SalesHeader.Get(Rec."Document Type", Rec."Document No.") then begin
            Rec."Salesperson Code" := SalesHeader."Salesperson Code";
            Rec."2nd Salesperson Code" := SalesHeader."2nd Salesperson Code";
            Rec."3rt Salesperson Code" := SalesHeader."3rt Salesperson Code";
        end;
        //-Q17181 FIN005
    end;
}
