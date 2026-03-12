pageextension 50211 "ItemList_SalesPrices" extends "Item List"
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
