pageextension 50203 "CustomerCard_Reminders" extends "Customer Card"
{
    layout
    {
        addfirst(FactBoxes)
        {
            part(RemindersFactbox; "Customer Reminders Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Customer No." = FIELD("No.");
            }
        }
    }
}
