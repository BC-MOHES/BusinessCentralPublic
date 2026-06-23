// pageextension 50074 "ExtExtendedeText" extends "Extended Text"
// {
//     actions
//     {
//         // Adding a new action group 'MyNewActionGroup' in the 'Creation' area
//         addlast(processing)
//         {

//             action(Uso)
//             {
//                 Caption = 'Uso para';
//                 Image = Lot;
//                 ApplicationArea = All;
//                 RunObject = Page "TextModuleUsageList";
//                 RunPageLink = "Table Name" = field("Table Name"), "No." = field("No."), "Language Code" = field("Language Code"), "Text No." = field("Text No.");



//             }
//         }
//     }
// }
