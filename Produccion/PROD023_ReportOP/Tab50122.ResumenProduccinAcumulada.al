table 50122 "Resumen Producción Acumulada"
{
    Caption = 'Resumen producción acumulada';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Item; Code[20])
        {
            Caption = 'Item';
        }

        field(5; Dec1; Decimal)
        {
            Caption = 'Dec1';
        }
        field(6; Dec2; Decimal)
        {
            Caption = 'Dec2';
        }
        field(7; Dec3; Decimal)
        {
            Caption = 'Dec3';
        }
        field(8; Dec4; Decimal)
        {
            Caption = 'Dec4';
        }
        field(9; Dec5; Decimal)
        {
            Caption = 'Dec5';
        }
        field(10; Dec6; Decimal)
        {
            Caption = 'Dec6';
        }
        field(11; Dec7; Decimal)
        {
            Caption = 'Dec7';
        }
        field(12; Dec8; Decimal)
        {
            Caption = 'Dec8';
        }
        field(13; Description; Text[250])
        {
            Caption = 'Dec8';
        }

        field(14; Dec9; Decimal)
        {
            Caption = 'Dec9';
        }

        field(15; Hoja_Cantidad; Decimal)
        {
            Caption = 'Hoja_Cantidad';
        }
        field(16; Hoja_Precio; Decimal)
        {
            Caption = 'Hoja_Precio';
        }
        field(17; Hoja_Periodo; text[50])
        {
            Caption = 'Hoja_Periodo';
        }
        field(18; "Prime Cost Price"; Decimal)
        {
            Caption = 'Prime Cost Price';
        }
        field(19; "Prime Cost Amount"; Decimal)
        {
            Caption = 'Prime Cost Price';
        }

        field(20; "Value Added Price"; Decimal)
        {
            Caption = 'Value Added Price';
        }
        field(21; "Value AddedAmount"; Decimal)
        {
            Caption = 'Value Added Price';
        }

        field(22; "SalesKilos"; Decimal)
        {
        }

        field(23; "SalesPrice"; Decimal)
        {
        }

        field(24; "SalesAmount"; Decimal)
        {
        }

        field(25; "HomeConsKilos"; Decimal)
        {
        }

        field(26; "HomeConsPrice"; Decimal)
        {
        }

        field(27; "HomeConsAmount"; Decimal)
        {
        }

        field(28; "DQO_ResPrice"; Decimal)
        {
        }
        field(29; "DQO_ResAmount"; Decimal)
        {
        }
        field(30; "TasaHorariaPrice"; Decimal)
        {
        }
        field(31; "TasaHorariaAmount"; Decimal)
        {
        }
        field(32; "ProductionKilos"; Decimal)
        {
        }
        field(33; "ProductionPrice"; Decimal)
        {
        }
        field(34; "ProductionAmount"; Decimal)
        {
        }
        field(35; "StockIniKilos"; Decimal)
        {
        }
        field(36; "StockIniPrice"; Decimal)
        {
        }
        field(37; "StockIniAmount"; Decimal)
        {
        }
        field(38; "StockFinKilos"; Decimal)
        {
        }
        field(39; "StockFinPrice"; Decimal)
        {
        }
        field(40; "StockFinAmount"; Decimal)
        {
        }
        field(41; "CostKilos"; Decimal)
        {
        }
        field(42; "CostPrice"; Decimal)
        {
        }
        field(43; "CostAmount"; Decimal)
        {
        }
        field(44; "CostSalesKilos"; Decimal)
        {
        }
        field(45; "CostSalesPrice"; Decimal)
        {
        }
        field(46; "CostSalesAmount"; Decimal)
        {
        }
        field(47; "AuConsAntKilos"; Decimal)
        {
        }
        field(48; "AuConsAntPrice"; Decimal)
        {
        }
        field(49; "AuConsAntAmount"; Decimal)
        {
        }
        field(50; "AuConsActKilos"; Decimal)
        {
        }
        field(51; "AuConsActPrice"; Decimal)
        {
        }
        field(52; "AuConsActAmount"; Decimal)
        {
        }
        field(53; "MBIKilos"; Decimal)
        {
        }
        field(54; "MBIPrice"; Decimal)
        {
        }
        field(55; "MBIAmount"; Decimal)
        {
        }
        field(56; "WasteQty"; Decimal)
        {
        }
        field(57; "WastePrice"; Decimal)
        {
        }
        field(58; "WasteTotal"; Decimal)
        {
        }
        field(59; "AddedValuePriceLY"; Decimal)
        {
        }
        field(60; "AddedValuePrice"; Decimal)
        {
        }

        field(61; "AddedValueQty"; Decimal)
        {
        }
        field(62; "AddedValueTotal"; Decimal)
        {
        }

        field(63; TotalDQOQty; Decimal)
        {
        }
        field(64; TotalDQOPrice; Decimal)
        {
        }
        field(65; TotalDQOValue; Decimal)
        {
        }
        field(66; HorasStockIni; Decimal)
        {
        }
        field(67; HorasStockFin; Decimal)
        {
        }
        field(68; IncrementoHoraStd; Decimal)
        {
        }
        field(69; TasaHoraStdLastYear; Decimal)
        {
        }
        field(70; IncrementoHoraStdLastYear; Decimal)
        {
        }
        field(71; Valoracion; Option)
        {
            OptionMembers = "PMIS","PMP","Last purchase price";
        }
        field(72; "AddedValueQtyAA"; Decimal)
        {
        }
        field(73; "AddedValueTotalAA"; Decimal)
        {
        }





    }
    keys
    {
        key(PK; Item)
        {
            Clustered = true;
        }
    }
}
