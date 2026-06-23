codeunit 50010 "Upgrade Extension"
{
    Subtype = Upgrade;

    trigger OnUpgradePerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(ReasonLbl) then exit;

        PerformUpgrade();

        UpgradeTag.SetUpgradeTag(ReasonLbl);
    end;

    local procedure PerformUpgrade()
    var
    begin
        // MoveOldTableNameVarData();
        MoveFieldExtensionData();
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", 'OnGetPerCompanyUpgradeTags', '', false, false)]
    local procedure OnGetPerCompanyUpgradeTags(var PerCompanyUpgradeTags: List of [Code[250]]);
    begin
        PerCompanyUpgradeTags.Add(ReasonLbl);
    end;

    // local procedure MoveOldTableNameVarData()
    // var
    //     OldTableNameVar: Record "OldTableName";
    //     NewTableNameVar: Record "NewTableName";
    // begin
    //     if OldTableNameVar.FindSet() then
    //         repeat
    //             NewTableNameVar.TransferFields(OldTableNameVar);
    //             NewTableNameVar.SystemId := OldTableNameVar.SystemId;
    //             NewTableNameVar.Insert(false, true);

    //         until OldTableNameVar.Next() < 1;
    // end;

    local procedure MoveFieldExtensionData()
    var
        MyTable: Record "Calidades por lote LIMS";
    begin
        if MyTable.FindSet() then
            repeat
                MyTable."Descripción New" := MyTable."Descripción";

                MyTable.modify(false);
            until MyTable.Next() < 1;
    end;

    var
        ReasonLbl: Label 'TodasEmpresas-Cambio_DescripcionLoteLims_sin_TableRelation-20221216', Locked = true;
}