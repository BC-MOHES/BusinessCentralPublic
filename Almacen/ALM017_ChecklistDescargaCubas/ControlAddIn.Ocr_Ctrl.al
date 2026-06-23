controladdin "OCR_Ctrl"
{
    RequestedHeight = 700;
    MinimumHeight = 700;
    MaximumHeight = 700;
    RequestedWidth = 700;
    MinimumWidth = 700;
    MaximumWidth = 700;
    VerticalStretch = true;
    VerticalShrink = true;
    HorizontalStretch = true;
    HorizontalShrink = true;
    Scripts =
        'scripts/vendor/jquery.min.js',
        'scripts/vendor/modernizr.min.js',
        'scripts/vendor/bootstrap.min.js',
        'scripts/vendor/jquery.Jcrop.js',
        'scripts/vendor/tesseract.min.js',
        'scripts/vendor/glfx.min.js',
        'scripts/main.js';
    StyleSheets =
        'scripts/bootstrap.min.css',
        'scripts/jquery.Jcrop.min.css',
        'scripts/main.css';


    procedure SaveOCR();
    procedure SaveOCRPrueba();
    event OCRTaken(Video: Text; Texto: Text);
    event OCRTakenPrueba(Video: Text; Texto: Text);

}