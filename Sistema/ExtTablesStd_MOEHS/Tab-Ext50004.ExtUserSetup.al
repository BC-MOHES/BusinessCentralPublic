/// <summary>
/// TableExtension "ExtUserSetup" (ID 50004) extends Record User Setup.
/// </summary>
tableextension 50004 ExtUserSetup extends "User Setup"
{

    fields
    {
        field(50000; "Permite sin homologación"; Boolean)
        {
            Caption = 'Allows without homologation';
            DataClassification = ToBeClassified;
        }
        field(50001; "Usuario de Servicio"; Boolean)
        {
            Caption = 'Service User';
            DataClassification = ToBeClassified;
        }
        field(50002; "Usuario de Limpieza Salas"; Boolean)
        {
            Caption = 'Room Cleaning User';
            DataClassification = ToBeClassified;
        }
        field(50010; Departamento; Code[50])
        {
            Caption = 'Department';
            FieldClass = FlowField;
            CalcFormula = lookup("User Group MOEHS"."Departamento" where("Code" = field("User Group MOEHS")));
        }
        field(50011; "Approver ID 2"; Code[50])
        {
            Caption = 'Approver ID 2';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50020; "Approver ID 3"; Code[50])
        {
            Caption = 'Approver ID 3';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50012; "ID Aprobador etiquetas 1"; Code[50])
        {
            Caption = 'Label Approver ID 1';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50013; "ID Aprobador etiquetas 2"; Code[50])
        {
            Caption = 'Label Approver ID 2';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50014; "ID Aprobador etiquetas 3"; Code[50])
        {
            Caption = 'Label Approver ID 3';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50015; "ID Aprobador etiquetas 4"; Code[50])
        {
            Caption = 'Label Approver ID 4';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50016; "ID Aprobador etiquetas 5"; Code[50])
        {
            Caption = 'Label Approver ID 5';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50017; "ID Aprobador etiquetas 6"; Code[50])
        {
            Caption = 'Label Approver ID 6';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50018; "ID Aprobador etiquetas 7"; Code[50])
        {
            Caption = 'Label Approver ID 7';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50019; "Id. perfil aprobador"; Code[50])
        {
            Caption = 'Approver profile ID';
            DataClassification = ToBeClassified;
            TableRelation = "All Profile"."Profile ID";
        }
        field(50021; "ID Aprobador etiquetas 8"; Code[50])
        {
            Caption = 'Label Approver ID 8';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        //-->INTERNA014
        field(50022; "ID Aprobador etiquetas 9"; Code[50])
        {
            Caption = 'Label Approver ID 9';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        field(50023; "ID Aprobador etiquetas 10"; Code[50])
        {
            Caption = 'Label Approver ID 10';
            DataClassification = ToBeClassified;
            TableRelation = "User Setup"."User ID";
        }
        //<--INTERNA014
        field(50024; "User Group MOEHS"; Code[50])
        {
            Caption = 'User Group MOEHS';
            DataClassification = ToBeClassified;
            TableRelation = "User Group MOEHS";
        }
    }
}