// codeunit 50011 "InstallCodeunit"

// {
//     Subtype = Install;

//     trigger OnInstallAppPerCompany()
//     var
//         UpgradeTag: Codeunit "Upgrade Tag";
//     begin
//         if not UpgradeTag.HasUpgradeTag('CompanyName-Reason-20221214') then
//             UpgradeTag.SetUpgradeTag('CompanyName-Reason-20221214');
//     end;
// }