namespace ProyectoMOEHSPRO.ProyectoMOEHSPRO;

using Microsoft.Bank.BankAccount;

tableextension 50069 ExtBankAccount extends "Bank Account"
{
    fields
    {
        field(50100; "Exportar a XRT"; Boolean)
        {
            Caption = 'Exportar a XRT';
            DataClassification = ToBeClassified;
        }

        field(50101; "Código XRT"; Code[20])
        {
            Caption = 'Código XRT';
            DataClassification = ToBeClassified;
        }
    }
}
