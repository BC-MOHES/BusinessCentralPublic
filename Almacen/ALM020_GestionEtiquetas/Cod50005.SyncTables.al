/// <summary>
/// Codeunit "SyncTables" SQL Extern (ID 50005).
/// </summary>
codeunit 50005 SyncTables
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::LogInManagement, 'OnShowTermsAndConditions', '', true, true)]

    local procedure SyncTables()
    begin
        IF HASTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA') THEN
            UNREGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA');
        // Autenticación SQL........
        //    REGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA', 'Server=SQL-LIMS;Initial Catalog=STARLIMSDATA_DES;User ID=BCConn;Password=Pandora0520;');
        // LIMS Producción
        //    REGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA', 'Server=SQL-LIMS;Initial Catalog=STARLIMSDATA;User ID=BCConn;Password=Pandora0520;');

        // Autenticación Windows.......
        // LIMS TEST>>>
        // REGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA', 'Server=LIMS-DEV-SQL;Initial Catalog=STARLIMSDATA;Integrated Security=SSPI;');
        // LIMS Producción>>>
        REGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA', 'Server=LIMS-PRD-SQL;Initial Catalog=STARLIMSDATA;Integrated Security=SSPI;');
        SETDEFAULTTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL, 'STARLIMSDATA');
    end;

    //local procedure SyncTablesQR()
    // begin
    // IF HASTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL2, 'moehs_tthegap') THEN
    // UNREGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL2, 'moehs_tthegap');
    // //Autenticación SQL
    // REGISTERTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL2, 'moehs_tthegap', 'Server=vl24415.dinaserver.com;Initial Catalog=moehs_tthegap;User ID=moehs_tthegap;Password=HrtQ8j104;-};');
    // SETDEFAULTTABLECONNECTION(TABLECONNECTIONTYPE::ExternalSQL2, 'moehs_tthegap');
    // end;
}

