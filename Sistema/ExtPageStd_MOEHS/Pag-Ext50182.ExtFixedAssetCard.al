pageextension 50182 ExtFixedAssetCard extends "Fixed Asset Card"
{
    layout
    {
        addafter(Description)
        {
            field("Description 2"; "Description 2")
            {
                Editable = true;
            }
        }
    }

}
