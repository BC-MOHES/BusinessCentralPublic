/// <summary>
/// TableExtension ExtItem (ID 50006) extends Record Item.
/// </summary>
tableextension 50006 "ExtItem" extends Item
{
    fields
    {
        field(50001; "Originator"; Text[50])
        {
            Caption = 'Originator';
            DataClassification = ToBeClassified;
        }
        field(50002; "Gestionar con LIMS"; Boolean)
        {
            Caption = 'Manage with LIMS';
            DataClassification = ToBeClassified;
        }
        field(50004; "QC Notes"; Text[40])
        {
            Caption = 'QC Notes';
            DataClassification = ToBeClassified;
        }
        field(50010; "Pharmaeuropa"; Boolean)
        {
            Caption = 'Pharmaeuropa';
            DataClassification = ToBeClassified;
        }
        field(50011; "Pharma. Forum"; Boolean)
        {
            Caption = 'Pharma. Forum';
            DataClassification = ToBeClassified;
        }
        field(50012; "Pharma. EP"; Boolean)
        {
            Caption = 'Pharma. EP';
            DataClassification = ToBeClassified;
        }
        field(50013; "Pharma. USP"; Boolean)
        {
            Caption = 'Pharma. USP';
            DataClassification = ToBeClassified;
        }
        field(50014; "Pharma. JP"; Boolean)
        {
            Caption = 'Pharma. JP';
            DataClassification = ToBeClassified;
        }
        field(50018; Bulk; Boolean)
        {
            Caption = 'Bulk';
            DataClassification = ToBeClassified;
        }
        field(50019; "Observaciones Pharm."; Text[30])
        {
            Caption = 'Pharm. Observations';
            DataClassification = ToBeClassified;
        }
        field(50020; "IMS 1"; Integer)
        {
            Caption = 'IMS 1';
            DataClassification = ToBeClassified;
        }
        field(50021; "IMS 2"; Integer)
        {
            Caption = 'IMS 2';
            DataClassification = ToBeClassified;
        }
        field(50022; "IMS 3"; Integer)
        {
            Caption = 'IMS 3';
            DataClassification = ToBeClassified;
        }
        field(50023; Criticidad; Option)
        {
            Caption = 'Criticality';
            DataClassification = ToBeClassified;
            OptionMembers = " ","Crítico","No Crítico","No Crítico Evaluable";
        }
        field(50031; "kg EUR 1"; Integer)
        {
            Caption = 'kg EUR 1';
            DataClassification = ToBeClassified;
        }
        field(50032; "kg EUR 2"; Integer)
        {
            Caption = 'kg EUR 2';
            DataClassification = ToBeClassified;
        }
        field(50033; "kg EUR 3"; Integer)
        {
            Caption = 'kg EUR 3';
            DataClassification = ToBeClassified;
        }
        field(50035; "kg USA 1"; Integer)
        {
            Caption = 'kg USA 1';
            DataClassification = ToBeClassified;
        }
        field(50036; "kg USA 2"; Integer)
        {
            Caption = 'kg USA 2';
            DataClassification = ToBeClassified;
        }
        field(50037; "kg USA 3"; Integer)
        {
            Caption = 'kg USA 3';
            DataClassification = ToBeClassified;
        }
        field(50041; "kg Row 1"; Integer)
        {
            Caption = 'kg Row 1';
            DataClassification = ToBeClassified;
        }
        field(50042; "kg Row 2"; Integer)
        {
            Caption = 'kg Row 2';
            DataClassification = ToBeClassified;
        }
        field(50043; "kg Row 3"; Integer)
        {
            Caption = 'kg Row 3';
            DataClassification = ToBeClassified;
        }
        field(50050; "Situación"; Boolean)
        {
            Caption = 'Situation';
            DataClassification = ToBeClassified;

        }
        field(50060; Estatus; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = " ","L1","L2","L3","P1","P2","P3","CM","IND";
        }
        field(50062; IP; Option)
        {
            Caption = 'IP';
            DataClassification = ToBeClassified;
            OptionMembers = " ","PUBLI","A1","B1";
        }
        field(50064; "Obs. IP"; Text[1])
        {
            Caption = 'Obs. IP';
            DataClassification = ToBeClassified;
        }
        field(50070; "Patente Moehs"; Date)
        {
            Caption = 'Moehs Patent';
            DataClassification = ToBeClassified;
        }
        field(50074; "Obs. Pat. Moehs"; Text[1])
        {
            Caption = 'Moehs Patent Observations';
            DataClassification = ToBeClassified;
        }
        field(50075; "Patente ESP."; Date)
        {
            Caption = 'Patent ESP.';
            DataClassification = ToBeClassified;
        }
        field(50079; "Obs. Pat. ESP."; Text[1])
        {
            Caption = 'Obs. Pat. ESP.';
            DataClassification = ToBeClassified;
        }
        field(50080; "Patente EUR."; Date)
        {
            Caption = 'Patent EUR.';
            DataClassification = ToBeClassified;
        }
        field(50084; "Obs. Pat. EUR."; Text[1])
        {
            Caption = 'Obs. Pat. EUR.';
            DataClassification = ToBeClassified;
        }
        field(50085; "Patente USA."; Date)
        {
            Caption = 'Patent USA.';
            DataClassification = ToBeClassified;
        }
        field(50089; "Obs. Pat. USA."; Text[1])
        {
            Caption = 'Obs. Pat. USA.';
            DataClassification = ToBeClassified;
        }
        field(50090; "Patente JP."; Date)
        {
            Caption = 'Patent JP.';
            DataClassification = ToBeClassified;
        }
        field(50094; "Obs. Pat. JP."; Text[1])
        {
            Caption = 'Obs. Pat. JP.';
            DataClassification = ToBeClassified;
        }

        field(50100; "P IV"; Date)
        {
            Caption = 'P IV';
            DataClassification = ToBeClassified;
        }
        field(50101; "NO Picking"; Boolean)
        {
            Caption = 'NO Picking';
            DataClassification = ToBeClassified;
        }

        field(50103; "Variante Obligatoria"; Boolean)
        {
            Caption = 'Mandatory Variant';
            DataClassification = ToBeClassified;
        }
        modify("Stockout Warning")
        {
            OptionCaption = 'A,B,C';
        }
        field(50104; "Seveso Inventory"; Decimal)
        {
            Caption = 'Seveso Inventory';
            // Añadir para que funcione SEVESO
            // FieldClass = FlowField;
            // CalcFormula = sum("Inventory Overview"."Quantity (Base)" where ("Item No."=field("No."),"Location Code"=filter('MOEHS'|'SERVI')));
            DataClassification = ToBeClassified;
            ObsoleteState = Removed;
            ObsoleteReason = 'Campo calculado';
        }
        field(50105; "Obs. P IV"; Text[1])
        {
            Caption = 'Obs. P IV';
            DataClassification = ToBeClassified;
        }
        field(50106; "Use Only Approved Manufact"; Boolean)
        {
            Caption = 'Use Only Approved Manufacturers';
            DataClassification = ToBeClassified;
        }
        field(50110; "Lab. sample"; Text[1])
        {
            Caption = 'Lab. sample';
            DataClassification = ToBeClassified;
        }
        field(50120; "Pilots"; Text[1])
        {
            Caption = 'Pilots';
            DataClassification = ToBeClassified;
        }
        field(50200; "Chemical Name"; Text[500])
        {
            Caption = 'Chemical Name';
            DataClassification = ToBeClassified;
        }
        field(50201; "Tradename"; Text[100])
        {
            Caption = 'Tradename';
            DataClassification = ToBeClassified;
        }
        field(50202; "Nº CAS"; Text[30])
        {
            Caption = 'Nº CAS';
            DataClassification = ToBeClassified;
        }
        field(50204; "Nº ONU"; Text[100])
        {
            Caption = 'Nº ONU';
            DataClassification = ToBeClassified;
        }
        field(50206; ADR; Option)
        {
            Caption = 'ADR';
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Clase 1,Clase 2,Clase 3,Clase 4,Clase 5,Clase 6,Clase 7,Clase 8,Clase 9';
            OptionMembers = " ","Clase 1","Clase 2","Clase 3","Clase 4","Clase 5","Clase 6","Clase 7","Clase 8","Clase 9";
        }
        field(50207; "ADR Description"; Text[250])
        {
            Caption = 'ADR Description';
            DataClassification = ToBeClassified;
        }
        field(50208; "Nº REACH"; Text[30])
        {
            Caption = 'Nº REACH';
            DataClassification = ToBeClassified;
        }
        field(50209; "Pictograma"; MediaSet)
        {
            Caption = 'Pictogram';
            DataClassification = ToBeClassified;
        }
        field(50210; "MOEHS BCN"; Boolean)
        {
            Caption = 'MOEHS BCN';
            DataClassification = ToBeClassified;
        }
        field(50211; "MOEHS CATALANA"; Boolean)
        {
            Caption = 'MOEHS CATALANA';
            DataClassification = ToBeClassified;
        }
        field(50212; "MOEHS CANTABRA"; Boolean)
        {
            Caption = 'MOEHS CANTABRA';
            DataClassification = ToBeClassified;
        }
        field(50213; COPRIMA; Boolean)
        {
            Caption = 'COPRIMA';
            DataClassification = ToBeClassified;
        }
        field(50214; BENECHIM; Boolean)
        {
            Caption = 'BENECHIM';
            DataClassification = ToBeClassified;
        }
        field(50215; "MOEHS MALTA"; Boolean)
        {
            Caption = 'MOEHS MALTA';
            DataClassification = ToBeClassified;
        }
        field(50216; CHEMIRESEARCH; Boolean)
        {
            Caption = 'CHEMIRESEARCH';
            DataClassification = ToBeClassified;
        }
        field(50217; "Moehs Ibérica, S.L."; Boolean)
        {
            Caption = 'Moehs Ibérica, S.L.';
            DataClassification = ToBeClassified;
        }
        field(50250; NDC; Code[20])
        {
            Caption = 'NDC';
            DataClassification = ToBeClassified;
        }
        field(50261; "Descripción ADR etiquetas ENU"; Text[125])
        {
            Caption = 'Description ADR ENU labels';
            DataClassification = ToBeClassified;
        }
        //+Q17729 --> Q15932 FIN006 
        field(50270; "PMIS"; Decimal)
        {
            Caption = 'PMIS';
            DataClassification = ToBeClassified;
            DecimalPlaces = 4 :;
        }
        field(50271; "PMP"; Decimal)
        {
            Caption = 'PMP';
            DataClassification = ToBeClassified;
            DecimalPlaces = 4 :;
        }
        field(50272; "PMIS date"; Date)
        {
            Caption = 'PMIS date', Comment = 'Fecha PMIS';
            DataClassification = ToBeClassified;
        }
        field(50273; "PMP date"; Date)
        {
            Caption = 'PMP date', Comment = 'Fecha PMP';
            DataClassification = ToBeClassified;
        }
        field(50274; "PMIS last year"; Decimal)
        {
            Caption = 'PMIS last year', Comment = 'PMIS año anterior';
            DataClassification = ToBeClassified;
            DecimalPlaces = 4 :;
        }
        field(50275; "PMP last year"; Decimal)
        {
            Caption = 'PMP last year', Comment = 'PMP año anterior';
            DataClassification = ToBeClassified;
            DecimalPlaces = 4 :;
        }
        field(50276; "Stock at January 1"; Decimal)
        {
            Caption = 'Stock at January 1', Comment = 'Stock a 1 enero';
            DataClassification = ToBeClassified;
        }
        field(50277; "Valuation last year"; Decimal)
        {
            Caption = 'Valuation last year', Comment = 'Valoración Año anterior';
            DataClassification = ToBeClassified;
        }
        field(50278; "Associated product"; Code[20])
        {
            Caption = 'Associated product', Comment = 'Productio asociado';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }
        field(50279; "Standard cost Moehs"; Decimal)
        {
            Caption = 'Standard cost Moehs', Comment = 'Coste estándar Moehs';
            DataClassification = ToBeClassified;
        }
        field(50280; "DQO Coefficient"; Decimal)
        {
            Caption = 'DQO Coefficient', Comment = 'Coeficiente DQO';
            DataClassification = ToBeClassified;
        }
        field(50281; "Reference material"; Code[20])
        {
            Caption = 'Reference material', Comment = 'Materia referencia';
            DataClassification = ToBeClassified;
            TableRelation = Item;
        }

        field(50282; "Factor"; Decimal)
        {
            Caption = 'Factor';
            DataClassification = ToBeClassified;
            DecimalPlaces = 3 :;
            ObsoleteState = Removed;
            ObsoleteReason = 'Se cambia por campo calculado';
        }

        field(50283; "Standard Performance"; Decimal)
        {
            Caption = 'Standard Performance', Comment = 'Rendimiento Standard';
            DataClassification = ToBeClassified;
            DecimalPlaces = 2 :;
        }
        field(50284; "Standard Hourly Rate"; Decimal)
        {
            Caption = 'Tasa horaria std.';
            DataClassification = ToBeClassified;
            DecimalPlaces = 2 :;
        }
        field(50285; "Std. Hourly Rate Last Year"; Decimal)
        {
            Caption = 'Tasa horaria std. año anterior';
            DataClassification = ToBeClassified;
            DecimalPlaces = 2 :;
        }
        //-Q17729 --> Q15932 FIN006 
        field(50300; "NO Muestreable"; Boolean)
        {
            Caption = 'NOT Sampleable';
            DataClassification = ToBeClassified;
        }
        field(50301; "Clasificación"; Option)
        {
            Caption = 'Classification';
            DataClassification = ToBeClassified;
            OptionMembers = " ","PA","PI","MP","SUM","RES";
        }

        field(50400; "Production Structure No."; Code[20])
        {
            Caption = 'Production Structure No.';
            DataClassification = ToBeClassified;
            TableRelation = "Production Structure Header M"."No." WHERE("Production Structure Type" = CONST("Manufacturing Structure"));
        }
        field(50500; "Lote BCN"; Boolean)
        {
            Caption = 'BCN Lot';
            DataClassification = ToBeClassified;

        }
        field(50600; "Tolerance"; Decimal)
        {
            Caption = 'Tolerance';
            DataClassification = ToBeClassified;

        }
        field(50700; "Unit of Measure 2"; Code[10])
        {
            Caption = 'Unit of Measure 2';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure";

        }
        field(50800; "Seveso Inventory New"; Decimal)
        {
            CalcFormula = Sum("Item Ledger Entry".Quantity WHERE("Item No." = FIELD("No."),
                                                                  "Global Dimension 1 Code" = FIELD("Global Dimension 1 Filter"),
                                                                  "Global Dimension 2 Code" = FIELD("Global Dimension 2 Filter"),
                                                                  "Location Code" = FIELD("Location Filter"),
                                                                  "Drop Shipment" = FIELD("Drop Shipment Filter"),
                                                                  "Variant Code" = FIELD("Variant Filter"),
                                                                  "Lot No." = FIELD("Lot No. Filter"),
                                                                  "Serial No." = FIELD("Serial No. Filter"),
                                                                  "Unit of Measure Code" = FIELD("Unit of Measure Filter"),
                                                                  "Package No." = FIELD("Package No. Filter"),
                                                                  "Location Code" = const('MOEHS')));
            Caption = 'SEVESO Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;

        }
        field(50900; "GTIN Code"; Code[20])
        {
            Caption = 'GTIN Code';
            DataClassification = ToBeClassified;
        }
        field(50901; "SSCC Code"; Code[20])
        {
            Caption = 'SSCC Code';
            DataClassification = ToBeClassified;
        }
        field(50902; "Clasificacion regulatoria"; Option)
        {
            Caption = 'Regulatory classification';
            DataClassification = ToBeClassified;
            OptionMembers = " ","SM","INT","RM","N/A";
        }
        field(50905; "Storage Conditions"; Text[50])
        {
            Caption = 'Storage Conditions';
            DataClassification = ToBeClassified;
        }

        field(50906; "No costes"; Boolean)
        {
            Caption = 'No costes';
            DataClassification = ToBeClassified;
        }

        field(50907; "Coste PA"; Decimal)
        {
            Caption = 'Coste PA';
            DataClassification = ToBeClassified;
        }

        field(50908; "Factor New"; Decimal)
        {
            Caption = 'Factor';
            FieldClass = FlowField;
            CalcFormula = lookup("Item Unit of Measure"."Qty. per Unit of Measure" where("Item No." = field("No."), Code = const('KG')));
            DecimalPlaces = 4 :;
        }




    }

    trigger OnBeforeInsert()
    var
        CompanyInfo: Record "Company Information";
    begin
        Rec.Blocked := true;
        CompanyInfo.get();
        CompanyInfo.TestField(Master);
    end;

    trigger OnBeforeModify()
    var
        CompanyInfo: Record "Company Information";
        Text001: Label 'You cannot modify if the selected company is not the parent';
        UserSetup: Record "User Setup";
        ManufSetup: Record "Manufacturing Setup";
    begin
        CompanyInfo.get();
        //COMPROBAR A QUE DEPARTAMENTO PERTENECE EL USUARIO --> ÚNICAMENTE PODRÁ MODIFICAR EN PLANTAS QUE NO SEA MATRIZ ADMINISTRACIÓN E IT
        UserSetup.GET(UserId);
        ManufSetup.Get();
        //-106
        //UserSetup.TESTFIELD("Approver ID",USERID);
        UserSetup.CalcFields(Departamento);

        IF UserSetup.Departamento <> ManufSetup."Admin Group" THEN begin
            IF UserSetup.Departamento <> ManufSetup."IT Group" THEN begin
                if not CompanyInfo.Master then begin
                    Error(Text001);
                end;
            end;
        end;
    end;



}
