page 50078 "Waste Shipment"
{

    Caption = 'Waste Shipment Card';
    PageType = Card;
    SourceTable = "Waste Shipment Header";
    //DeleteAllowed = false;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last modif. date"; "Last modif. date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Created by"; "Created by")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Modify by"; "Modify by")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Send Date"; "Send Date")
                {
                    ApplicationArea = All;
                    //Editable = false;
                }
                field(Vendor; Vendor)
                {
                    ApplicationArea = All;
                }
                field("Vendor Description"; "Vendor Description New")
                {
                    ApplicationArea = All;
                }
                field(Address; "Adress New")
                {
                    ApplicationArea = All;
                }
                // field("Deliver to"; "Deliver to")
                // {
                //     ApplicationArea = All;
                // }
                // field("Deliver to Description"; "Deliver to Description")
                // {
                //     ApplicationArea = All;
                // }
                field("Shipping Adress Code"; "Shipping Adress Code")
                {
                    ApplicationArea = All;
                }
                field("Shipping Adress Name"; "Shipping Adress Name")
                {

                }
                field("Shipping Adress"; "Shipping Adress")
                {
                    ApplicationArea = All;
                }
                field(City; City)
                {
                    ApplicationArea = All;
                }
                field("Post Code"; "Post Code")
                {
                    ApplicationArea = All;
                }
                field(County; County)
                {
                    ApplicationArea = All;
                }
                field("Send it"; "Send it")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Invoiced; Invoiced)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group(Líneas)
            {
                part("Waste Shipment Line"; "Waste Shipment Line")
                {
                    // Filter on the sales orders that relate to the customer in the card page.
                    SubPageLink = "Document No." = FIELD("No.");
                    ApplicationArea = all;
                    Editable = BoolEditable;

                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Send)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = SendTo;


                trigger OnAction();
                var
                    WasteLine: Record "Waste Shipment Line New";

                begin
                    Rec.TestField("Send it", false);
                    Rec."Send it" := true;
                    Rec."Send Date" := Today;
                    Rec.Modify();

                    WasteLine.Reset();
                    WasteLine.SetRange("Document No.", Rec."No.");
                    if WasteLine.FindSet() then begin
                        repeat
                            WasteLine."Send it" := true;
                            WasteLine.Modify();
                        until WasteLine.Next() = 0;
                    end;

                    commit;

                    //GENERAR REPORT DE RESIDUOS
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Waste Shipment Report", true, true, Rec);


                end;
            }

            action(Print)
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Print;


                trigger OnAction();

                begin

                    //GENERAR REPORT DE RESIDUOS
                    //Rec.TestField("Send it", true);
                    Rec.SetRange("No.", "No.");
                    REPORT.RunModal(REPORT::"Waste Shipment Report", true, true, Rec);


                end;
            }
        }
    }

    var
        BoolEditable: Boolean;

    trigger OnOpenPage()
    begin
        if Rec."Send it" then
            BoolEditable := false
        else
            BoolEditable := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        UserSetup: Record "User Setup";
        IntroducirRFID: Page "Introducir RFID";
        UsuarioRFID: Record "Usuarios RFID";
        Text003_RFID: Label 'You are not authorized to receive';
        UsuarioServicio: Boolean;
        ScannerPage: Page "RFID Scanner";
        Options: Text[80];
        Selected: Integer;
        Text000: Label 'Scan with camera, RFID scanner';
        Text001: Label 'You selected option %1.';
        Text002: Label 'Choose one of the options:';
        Text003: Label 'Canceled process';
        Text004: Label 'You must validate yourself as a user';
        ManufacturingSetup: Record "Manufacturing Setup";
    begin


        //COMPROBACIÓN SI ES USUARIO DE SERVICIO
        if UserSetup.GET(UserId) then begin
            if UserSetup."Usuario de Servicio" then begin
                //ENTRADA A TRAVÉS DE RFID
                Options := Text000;
                Selected := Dialog.StrMenu(Options, 1, Text002);
                if Selected = 1 then begin
                    ScannerPage.SetConsumo(true);
                    if ScannerPage.RunModal() = Action::OK then begin
                        Rec."Created by" := ScannerPage.GetUsuario();
                        //Rec.Modify();
                    end;
                    if Rec."Created by" = '' then begin
                        Error(Text003);
                    end;
                end
                else begin
                    if Selected = 2 then begin
                        //ENTRADA A TRAVÉS DE RFID
                        if IntroducirRFID.RunModal() = Action::OK then begin
                            if not UsuarioRFID.Get(IntroducirRFID.GetRFID()) then
                                Error(Text003_RFID);
                            Rec."Created by" := UsuarioRFID."User Name";
                            //Rec.Modify();
                        end
                        else
                            Error(Text004);
                    end
                    else begin
                        if Rec."Created by" = '' then
                            Error(Text004);
                    end;
                end;
            end
            else begin
                "Created by" := UserId;
            end;
        end;
    end;


}