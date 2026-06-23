table 50076 Salas
{
    // 232 17.12.20 VCC: Creación tabla.
    // 290 13.05.21 VCC: último producto y lote.

    // DataPerCompany = false;

    fields
    {
        field(1; Sala; Code[20])
        {
            Caption = 'Room';
        }
        field(2; "Descripción"; Text[50])
        {
            Caption = 'Description';
        }
        field(3; Empresa; Text[30])
        {
            TableRelation = Company;
            //Caption = 'Company';
        }
        field(4; Suelo; Boolean)
        {
            //Caption = 'Floor';
        }
        field(5; "Superficies Horizontales"; Boolean)
        {
            // Caption = 'Horizontal Surfaces';
        }
        field(6; "Tubo Extracción"; Boolean)
        {
            // Caption = 'Extraction tube';
        }
        field(7; "Filtro Extracción"; Boolean)
        {
            // Caption = 'Filter Extraction';
        }
        field(8; "Paredes y Techos"; Boolean)
        {
            // Caption = 'Walls and Ceilings';
        }
        field(9; "Último producto"; Code[20])
        {
            // Caption = 'Last Item';
        }
        field(10; "Último Lote"; Code[20])
        {
            // Caption = 'Last Lot';
        }
        field(11; "Último producto descripción"; Text[100])
        {
            // Caption = 'Last Item Description';
        }
        field(12; Estado; Option)
        {
            OptionCaption = 'Not Available,In Process,Available';
            OptionMembers = "Not Available","In Process",Available;
            // Caption = 'Status';
        }
        field(13; "Fecha último muestreo"; Date)
        {
            // Caption = 'Last sampling date';
        }
        field(14; "Hora último muestreo"; Time)
        {
            // Caption = 'Last sampling hour';
        }

        //CAMPOS PARA LIMPIEZA PERIODICA SEGUN FRECUENCIA
        field(15; "Frec Suelo"; Integer)
        {

        }
        field(16; "Frec Superficies Horizontales"; Integer)
        {

        }
        field(17; "Frec Tubo Extraccion"; Integer)
        {

        }
        field(18; "Frec Filtro Extraccion"; Integer)
        {

        }
        field(19; "Frec Parades y Techos"; Integer)
        {

        }
        field(20; "Frec Cristales"; Integer)
        {

        }
        field(21; "Frec Zona Pesajes"; Integer)
        {

        }
        field(22; "Frec Mesa de Utensilios"; Integer)
        {

        }

        field(23; "Ult Fecha Suelo"; Date)
        {

        }
        field(24; "Ult Fecha Superficies Horiz"; Date)
        {

        }
        field(25; "Ult Fecha Tubo Extraccion"; Date)
        {

        }
        field(26; "Ult Fecha Filtro Extraccion"; Date)
        {

        }
        field(27; "Ult Fecha Parades y Techos"; Date)
        {

        }
        field(28; "Ult Fecha Cristales"; Date)
        {

        }
        field(29; "Ult Fecha Zona Pesajes"; Date)
        {

        }
        field(30; "Ult Fecha Mesa de Utensilios"; Date)
        {

        }
    }

    keys
    {
        key(Key1; Sala, Empresa)
        {
        }
    }

    fieldgroups
    {
    }
}

