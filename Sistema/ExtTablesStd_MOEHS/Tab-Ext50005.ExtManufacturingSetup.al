/// <summary>
/// TableExtension "ExtManufacturingSetup" (ID 50005) extends Record Manufacturing Setup.
/// 20220525. DTM. VC DTM. Se añaden estos dos campos ("Libro diario OM" y "Seccion diario OM") para que en las operaciones de las tablas de Ordenes de 
///                        Mantenimiento tab50007 no hallan interferencias con el diario de consumos o de devoluciones que utiliza el Pablo Mora
///  DTM 20220531 PROD016 - Se añaden 6 nuevos campos de nuemros de serie para el ManufacturingSetup, tantos como tipos de Ordenes de Mantenimiento 
/// </summary>
tableextension 50005 ExtManufacturingSetup extends "Manufacturing Setup"
{
    fields
    {
        field(50011; "Production Structure Nos."; Code[20])
        {
            Caption = 'Production Structure Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50000; "Libro diario Consumos"; Code[10])
        {
            Caption = 'Consumption Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";

        }
        field(50001; "Sección diario Consumos"; Code[10])
        {
            Caption = 'Consumption Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario Consumos"));

        }
        field(50002; "Sección diario Devolución"; Code[10])
        {
            Caption = 'Return Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario Consumos"));

        }
        field(50003; "Libro diario Consumos Cubas"; Code[10])
        {
            Caption = 'Bulk Consumption Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";

        }
        field(50004; "Sección diario Consumos Cubas"; Code[10])
        {
            Caption = 'Bulk Consumption Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario Consumos Cubas"));

        }
        field(50005; "Almacén producción"; Code[10])
        {
            Caption = 'Production Warehouse';
            DataClassification = ToBeClassified;
            TableRelation = Location where("Use As In-Transit" = const(false));

        }
        field(50006; "Libro diario Transferencias"; Code[10])
        {
            Caption = 'Transfers Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";

        }
        field(50007; "Sección diario Transferencias"; Code[10])
        {
            Caption = 'Transfers Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario Transferencias"));

        }

        // 20220525. DTM. VC DTM. Se añaden estos dos campos para que en las operaciones de las tablas de Ordenes de Mantenimiento tab50007 no hallan interferencias
        // con el diario de consumos o de devoluciones que utiliza el Pablo Mora

        field(50008; "Libro diario OM"; Code[10])
        {
            Caption = 'Maintenance Orders Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";

        }
        field(50009; "Sección diario OM"; Code[10])
        {
            Caption = 'Maintenance Orders Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario OM"));

        }

        field(50010; "Componentes en Almacén"; Code[10])
        {
            Caption = 'Warehouse Componentes';
            DataClassification = ToBeClassified;
            TableRelation = Location where("Use As In-Transit" = const(false));
        }
        field(50015; "Almacén Muestras"; Code[10])
        {
            Caption = 'Samples Warehouse';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(50016; "Libro diario Capacidad"; Code[10])
        {
            Caption = 'Capacity Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Template";

        }
        field(50017; "Sección diario Capacidad"; Code[10])
        {
            Caption = 'Capacity Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario Capacidad"));

        }
        field(50018; "Libro diario Proyecto"; Code[10])
        {
            Caption = 'Project Journal Template';
            DataClassification = ToBeClassified;
            TableRelation = "Job Journal Template";

        }
        field(50019; "Sección diario Proyecto"; Code[10])
        {
            Caption = 'Project Journal Batch';
            DataClassification = ToBeClassified;
            TableRelation = "Job Journal Batch".Name WHERE("Journal Template Name" = FIELD("Libro diario Proyecto"));

        }
        field(50020; "Nros. partidas"; Code[10])
        {
            Caption = 'Picking Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50021; "Nros. incidencias"; Code[10])
        {
            Caption = 'Incidents Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50030; "Almacén Rechaces"; Code[10])
        {
            Caption = 'Reject Warehouse';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(50035; "Almacen Devoluciones"; Code[10])
        {
            Caption = 'Returns Warehouse';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }



        /// <summary>
        ///  // DTM 20220531 PROD016 - Se añaden 6 nuevos campos de nuemros de serie para el ManufacturingSetup, tantos como tipos de Ordenes de Mantenimiento
        ///                             que dependeran del tipo de orden "Order Type", uno para cada uno del os 6 tipos de orden de mantenimiento o trabajo
        /// </summary>      

        field(50040; "Ord. Mant. Mantenimiento Nos."; Code[20])
        {
            Caption = 'Maintenance Orders Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50041; "Ord. Mant. Limpieza Nos."; Code[20])
        {
            Caption = 'Cleaning Orders Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50042; "Ord. Mant. Ajustes Nos."; Code[20])
        {
            Caption = 'Consumption Settings Orders Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50043; "Ord. Mant. NO en OPs Nos."; Code[20])
        {
            Caption = 'No in OPs Orders Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50044; "Ord. Mant. Destroy Nos."; Code[20])
        {
            Caption = 'Desctruction Orders Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50045; "Ord. Mant. Ecologia Nos."; Code[20])
        {
            Caption = 'Ecology Orders Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }

        field(50046; "Approving QA Group"; Code[100])
        {
            Caption = 'Approving QA Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }

        field(50047; "Admin Group"; Code[100])
        {
            Caption = 'Admin Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }
        field(50048; "Approving QC Group"; Code[100])
        {
            Caption = 'Approving QC Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }
        field(50049; "IT Group"; Code[100])
        {
            Caption = 'IT Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }
        field(50050; "Compras Group"; Code[100])
        {
            Caption = 'Purchase Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }
        field(50051; "Almacen Group"; Code[100])
        {
            Caption = 'Warehouse Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }
        field(50052; "Produccion Group"; Code[100])
        {
            Caption = 'Production Group';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS".Code;
        }
        field(50100; "Prod. BOM Vers. Nos."; Code[20])
        {
            Caption = 'Production BOM Vers. Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50101; "Routing Vers. Nos."; Code[20])
        {
            Caption = 'Routing Vers. Nos.';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(50102; "Sala materias primas"; Code[50])
        {
            Caption = 'Raw materials room';
            DataClassification = ToBeClassified;
            TableRelation = Salas;
        }
        field(50103; "Sin calidades"; Boolean)
        {
            Caption = 'No qualities';
            DataClassification = ToBeClassified;

        }

        field(50110; "Bottling Order Nos."; Code[20])
        {
            Caption = 'Bottling Order Nos.';
            TableRelation = "No. Series";
        }
        field(50111; "Re-Bottling Order Nos."; Code[20])
        {
            Caption = 'Re-Bottling Order Nos.';
            TableRelation = "No. Series";
        }

        field(50112; "No. serie Tareas IT"; Code[20])
        {
            Caption = 'IT Tasks Nos.';
            TableRelation = "No. Series";
        }
        field(50113; "No. Mod Etiq Particion Pallet"; Integer)
        {
            Caption = 'Pallet Partition Label Module Nos.';
        }
        field(50114; "No. serie Ficha Stock"; Code[20])
        {
            Caption = 'Stock Sheet Nos.';
            TableRelation = "No. Series";
        }
        field(50115; "No. serie Ficha Horas"; Code[20])
        {
            Caption = 'Hours Sheet Nos.';
            TableRelation = "No. Series";
        }
        field(50116; "No. serie Residuos"; Code[20])
        {
            Caption = 'Waste Nos.';
            TableRelation = "No. Series";
        }




    }
}


