pageextension 50205 "CustLedgerEntry Threshold Ext" extends "Customer Ledger Entries"
{
    layout
    {
        addafter("Due Date")
        {
            field("NumberOfDaysExpired"; Rec."NumberOfDaysExpired")
            {
                ApplicationArea = All;
                StyleExpr = DaysStyle;
            }
        }
    }

    var
        ThresholdSetup: Record "Threshold Setup";
        ThresholdSetupNotification: Notification;
        DaysStyle: Text;

    trigger OnOpenPage()
    begin
        if not ThresholdSetup.Get() then
            ShowThresholdSetupNotification();
    end;

    trigger OnAfterGetRecord()
    var
        DaysExpired: Integer;
    begin
        if (Rec."Due Date" <> 0D) and (Rec."Due Date" < Today) then
            DaysExpired := Today - Rec."Due Date"
        else
            DaysExpired := 0;

        Rec."NumberOfDaysExpired" := DaysExpired;

        if ThresholdSetup.Get() then begin
            if DaysExpired >= ThresholdSetup."Threshold 2 Value" then
                DaysStyle := Format(ThresholdSetup."Threshold 2 Style")
            else
                if DaysExpired >= ThresholdSetup."Threshold 1 Value" then
                    DaysStyle := Format(ThresholdSetup."Threshold 1 Style")
                else
                    DaysStyle := 'None';
        end;
    end;

    procedure ShowThresholdSetupNotification()
    var
        LabelMessage: Label 'Threshold Setup has not been completed. Please configure it now.';
        LabelAction: Label 'Open Setup';
    begin
        ThresholdSetupNotification.Message(LabelMessage);
        ThresholdSetupNotification.AddAction(LabelAction, Codeunit::"Threshold Setup Management", 'RunThresholdSetup');
        ThresholdSetupNotification.Send();
    end;
}
