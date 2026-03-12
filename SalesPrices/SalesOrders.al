pageextension 50210 SalesOrder extends "Sales Order"
{
    layout
    {
        addlast(content)
        {
            part(SalesPricesFactbox; "Sales Prices Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
            }
        }
    }
}
