controladdin PDF
{
    Scripts = 'scripts/pdf-lib.min.js',
    'scripts/download.js',
    'scripts/scripts.js';

    MaximumHeight = 1;
    MaximumWidth = 1;
    event DownloadPDF(stringpdffinal: text);
    procedure createPdf();
    procedure MergePDF(JObjectToMerge: text);

}