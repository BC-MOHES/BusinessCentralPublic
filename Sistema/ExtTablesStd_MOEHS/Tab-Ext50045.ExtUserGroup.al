tableextension 50045 "ExtUserGroup" extends "Security Group Buffer"
{
    fields
    {

        field(50005; "PA"; Boolean)
        {
            Caption = 'PA (Producto acabado)';
            DataClassification = ToBeClassified;
        }
        field(50006; "PI"; Boolean)
        {
            Caption = 'PI (Producto intermedio)';
            DataClassification = ToBeClassified;
        }
        field(50007; "MP"; Boolean)
        {
            Caption = 'MP (Materia prima)';
            DataClassification = ToBeClassified;
        }
        field(50008; "SVM"; Boolean)
        {
            Caption = 'SVM (Suministro)';
            DataClassification = ToBeClassified;
        }

    }
}
