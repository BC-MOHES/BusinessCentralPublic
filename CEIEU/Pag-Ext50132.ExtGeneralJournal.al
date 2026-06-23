pageextension 50132 ExtGeneralJournal extends "General Journal"
{
    actions
    {
        addlast(processing)
        {
            action(CalcularImporteComision)
            {
                Caption = 'Calcular importe comisión';
                ApplicationArea = All;
                Image = Calculate;
                trigger OnAction()
                var
                    CalcularImporteComision: Report CalcularImporteComision;
                begin
                    CalcularImporteComision.SetCurrentJournal(Rec."Journal Template Name", Rec."Journal Batch Name");
                    CalcularImporteComision.RunModal();
                end;
            }
        }
    }
}
