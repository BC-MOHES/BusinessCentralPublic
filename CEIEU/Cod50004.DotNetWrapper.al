dotnet
{
    assembly(mscorlib)
    {
        //type(System.DateTime; MyDateTime) { }

    }

    assembly(System)
    {
        type(System.Diagnostics.Process; ProcessD) { }
        type(System.Diagnostics.ProcessStartInfo; ProcessStartInfo) { }
        type(System.Diagnostics.ProcessWindowStyle; ProcessWindowsStyle) { }
    }

}
codeunit 50004 "DotNetWrapper"
{
    trigger OnRun()
    Begin

    End;

    procedure PrintExternalDocument(Path: text[100])
    begin
        if NOT CallDotnet(Path) then
            Error('Error on printing document %1 \\ERROR: %2', Path, GetLastErrorText());
    end;

    [TryFunction]
    local procedure CallDotNet(Path: Text[100])
    var
        [RunOnClient]
        Process: DotNet ProcessD;
        [RunOnClient]
        ProcessStarfInfo: DotNet ProcessStartInfo;
        [RunOnClient]
        ProcessWindowStyle: DotNet ProcessWindowsStyle;
        SFile: File;
    begin
        ProcessStarfInfo := ProcessStarfInfo.ProcessStartInfo(Path);
        ProcessStarfInfo.Verb := 'Print';
        ProcessStarfInfo.CreateNoWindow := true;
        ProcessStarfInfo.WindowStyle := ProcessWindowStyle.Hidden;
        Process.Start(ProcessStarfInfo);
    end;
}