controladdin "BC StartScanner"
{
    RequestedHeight = 500;
    MinimumHeight = 500;
    MaximumHeight = 500;
    // RequestedWidth = 600;
    // MinimumWidth = 1;
    // MaximumWidth = 600;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts =
        'scripts/Start.js',
        'https://unpkg.com/html5-qrcode';

    event ScannerReady()
    event ScanComplete(Result: Text)

    procedure StartScanner();
}