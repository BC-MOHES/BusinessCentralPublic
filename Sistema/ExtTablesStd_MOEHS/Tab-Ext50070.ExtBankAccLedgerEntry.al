namespace ProyectoMOEHSPRO.ProyectoMOEHSPRO;

using Microsoft.Bank.Ledger;

tableextension 50070 ExtBankAccLedgerEntry extends "Bank Account Ledger Entry"
{
    fields
    {
        field(50100; "Exportado a XRT"; Boolean)
        {
            Caption = 'Exportado a XRT';
            DataClassification = ToBeClassified;
        }

        field(50101; "Fecha exportación XRT"; DateTime)
        {
            Caption = 'Fecha exportación XRT';
            DataClassification = ToBeClassified;
        }
    }
}
