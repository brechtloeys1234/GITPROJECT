codeunit 50203 "Threshold Setup Management"
{
    procedure RunThresholdSetup(var ThresholdSetupNotification: Notification)
    var
        SetupPage: Page "Threshold Setup";
    begin
        SetupPage.Run();
    end;
}