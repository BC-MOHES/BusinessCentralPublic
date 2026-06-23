page 50324 "Calibracion"
{
    ApplicationArea = All;
    Caption = 'Calibracion';
    PageType = List;
    SourceTable = Calibracion;
    UsageCategory = Lists;
    //Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {

                field(No_Registro; No_Registro)
                {
                    ApplicationArea = All;
                }
                field(Nombre_Maquina; Nombre_Maquina)
                {
                    ApplicationArea = All;
                }
                field(Bascula; Bascula)
                {
                    ApplicationArea = All;
                }
                field(Modulo; Modulo)
                {
                    ApplicationArea = All;
                }
                field(Peso1Verificado; Peso1Verificado)
                {
                    ApplicationArea = All;
                }
                field(Peso2Verificado; Peso2Verificado)
                {
                    ApplicationArea = All;
                }
                field(FechaHora; FechaHora)
                {
                    ApplicationArea = All;
                }
                field(Empresa; Empresa)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}