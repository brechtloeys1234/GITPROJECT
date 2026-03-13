page 50202 "Threshold Setup"
{
    PageType = Card;
    SourceTable = "Threshold Setup";
    ApplicationArea = All;
    UsageCategory = Administration;
    InsertAllowed = false;
    DeleteAllowed = false;

    Caption = 'Threshold Setup';

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Threshold 1 Value"; Rec."Threshold 1 Value")
                {
                    ApplicationArea = All;
                }

                field("Threshold 1 Style"; Rec."Threshold 1 Style")
                {
                    ApplicationArea = All;
                }

                field("Threshold 2 Value"; Rec."Threshold 2 Value")
                {
                    ApplicationArea = All;
                }

                field("Threshold 2 Style"; Rec."Threshold 2 Style")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec."Primary Key" := 'SETUP';
            Rec.Insert();
        end;
    end;
}