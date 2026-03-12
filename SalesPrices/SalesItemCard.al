pageextension 50212 "ItemCard_SalesPrices" extends "Item Card"
{
    layout
    {
        addfirst(FactBoxes)
        {
            part(SalesPricesFactbox; "Sales Prices Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
        }
    }
}