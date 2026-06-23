tableextension 50011 "ExtGLAccount" extends "G/L Account"
{
    fields
    {
        field(50210; "Moehs BCN"; Boolean)
        {
            Caption = 'Moehs BCN';
            DataClassification = ToBeClassified;
        }
        field(50211; "Moehs Catalana"; Boolean)
        {
            Caption = 'Moehs Catalana';
            DataClassification = ToBeClassified;
        }
        field(50212; "Moehs Cantabra"; Boolean)
        {
            Caption = 'Moehs Cantabra';
            DataClassification = ToBeClassified;
        }
        field(50213; "Coprima"; Boolean)
        {
            Caption = 'Coprima';
            DataClassification = ToBeClassified;
        }
        field(50214; "Benechim"; Boolean)
        {
            Caption = 'Benechim';
            DataClassification = ToBeClassified;
        }
        field(50215; "Moehs Malta"; Boolean)
        {
            Caption = 'Moehs Malta';
            DataClassification = ToBeClassified;
        }
        field(50216; "CHEMIRESEARCH"; Boolean)
        {
            Caption = 'CHEMIRESEARCH';
            DataClassification = ToBeClassified;
        }
        field(50217; "Moehs Ibérica, S.L."; Boolean)
        {
            Caption = 'Moehs Ibérica, S.L.';
            DataClassification = ToBeClassified;
        }
        //+Q17729 --> Q15932 FIN006 
        field(50225; "Added value"; Option)
        {
            OptionMembers = " ","MOD","MOI","GGF","AMT","DQO","RES";
            Caption = 'Added value', Comment = 'Valor añadido';
            DataClassification = ToBeClassified;
        }
        //-Q17729 --> Q15932 FIN006 
    }
}
