tableextension 50048 "ExtGrupoRegistroIVAProducto" extends "VAT Product Posting Group"
{
    fields
    {

        field(50000; "Cód. IVA Interface"; Code[5])
        {
            Caption = 'Cód. IVA Interface';
            DataClassification = ToBeClassified;
        }



    }
}