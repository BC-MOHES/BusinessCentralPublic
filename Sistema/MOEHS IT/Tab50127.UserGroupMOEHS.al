table 50127 "User Group MOEHS"
{
    Caption = 'User Group';
    DataPerCompany = false;
    //LookupPageID = "User Groups";
    ReplicateData = false;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Departamento; Code[50])
        {
            Caption = 'Departamento';
        }
        field(4; "PA"; Boolean)
        {
            Caption = 'PA (Producto acabado)';
            DataClassification = ToBeClassified;
        }
        field(5; "PI"; Boolean)
        {
            Caption = 'PI (Producto intermedio)';
            DataClassification = ToBeClassified;
        }
        field(6; "MP"; Boolean)
        {
            Caption = 'MP (Materia prima)';
            DataClassification = ToBeClassified;
        }
        field(7; "SVM"; Boolean)
        {
            Caption = 'SVM (Suministro)';
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }


}