pageextension 50201 "CustLedgEntries_Reminders" extends "Customer Ledger Entries"
{
    layout
    {
        addfirst(FactBoxes)
        {
            part(RemindersFactbox; "Customer Reminders Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Customer No." = FIELD("Customer No.");
            }
        }
    }
}