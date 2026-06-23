page 50136 "MotivoRechazoEstrProd"
{
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field(EstructuraProd; EstructuraProd)
            {
                Caption = 'Production Structure No.';
            }
            field("Version"; VersionVar)
            {
                Visible = BoolVersion;
            }
            field(MotivoRechazo; MotivoRechazo)
            {
                Caption = 'Reason for rejection';
                MultiLine = true;
            }
        }
    }
    var
        EstructuraProd: Code[30];
        MotivoRechazo: Text;
        VersionVar: Integer;
        BoolVersion: Boolean;

    procedure GetComment(): Text
    begin
        exit(MotivoRechazo);
    end;

    procedure SetItemInfo(NewEstrProd: Code[30])
    begin
        EstructuraProd := NewEstrProd;

    end;

    procedure SetVersion(NewVersion: Integer)
    begin
        VersionVar := NewVersion;
        BoolVersion := true;
    end;


}