table 50201 "Threshold Setup"
{
    Caption = 'Threshold Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = CustomerContent;
        }

        field(2; "Threshold 1 Value"; Integer)
        {
            Caption = 'Threshold 1 Value';
            DataClassification = CustomerContent;
        }

        field(3; "Threshold 2 Value"; Integer)
        {
            Caption = 'Threshold 2 Value';
            DataClassification = CustomerContent;
        }

        field(4; "Threshold 1 Style"; Enum "Style Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Threshold 1 Style';
        }

        field(5; "Threshold 2 Style"; Enum "Style Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Threshold 2 Style';
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
