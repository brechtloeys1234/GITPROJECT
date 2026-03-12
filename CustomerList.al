pageextension 50202 "CustomerList_Reminders" extends "Customer List"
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