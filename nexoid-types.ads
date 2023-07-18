package Nexoid.Types
    with pure
is

    type Byte is mod 2**8 with size => 8;
    type Bcd is new Byte
        with
            dynamic_predicate => (Bcd and 16#0F#) < 16#0A# and then (Bcd and 16#F0#) < 16#A0#;

    type Bcd_Array is array (Positive range <>) of Bcd;
    type Byte_Array is array (Positive range <>) of Byte;

    type N1  is range 0 .. 10**1  - 1;
    type N2  is range 0 .. 10**2  - 1;
    type N6  is range 0 .. 10**6  - 1;
    type N12 is range 0 .. 10**12 - 1;
    type B4  is mod 2**32 with size => 8 * 4;

    type Acquirer_Number is new N2;
    type Currency_Exponent is new N1 range 0 .. 2
        with static_predicate => Currency_Exponent in 0 | 2; -- Realistic exponents are 0 and 2 only
    type Amount is new N12;
    type Binary_Amount is new B4;
    type Hold_Time_Type is new N6;

    type Transaction_Result_Type is (
        Approved, Declined, Aborted, Voice_Authorisation, Payment_Part_Only,
        Partially_Approved, Not_Supported, None);
    for Transaction_Result_Type use (
        Approved => 0, Declined => 1, Aborted => 2, Voice_Authorisation => 3,
        Payment_Part_Only => 4, Partially_Approved => 5,
        Not_Supported => 30, -- Not specified in nexo
        None => 99
    );

    type Nok_Reason_Type is (None, Cancelled, Card_blocked, Card_Missing,
        Chip_Error, Data_Error, Empty_list, Conditions_of_use_not_satisfied,
        Missing_data, No_card_inserted, No_profile, Not_Accepted, Timeout,
        Aborted, Fallback_Prohibited, Configuration_Error, CAM_Failed,
        Kernel_Error, Technical_Error, Amount_Error, Delivery_Error,
        Data_Entry_Error, Original_Transaction_Not_Found, No_permission,
        Test_Card_Not_Allowed, Not_Implemented, Technology_not_supported);

    type Kernel_Id_Type is (None, C1, C2, C3, C4, C5, C6, C7, GiroCard, CPACE, E, M);
    for Kernel_Id_Type use (
        None => 0,
        C1 => 1,
        C2 => 2,
        C3 => 3,
        C4 => 4,
        C5 => 5,
        C6 => 6,
        C7 => 7,
        GiroCard => 16#2A#,
        CPACE => 16#2E#,
        E => 16#3E#,
        M => 16#3F#);

    type Kernel_Mode_Type is (None, Full, Extract_PAN);

    type Technology_Type is (None, EMV_Chip, Magnetic_Stripe, Manual_Entry,
        Non_EMV_Chip, Fallback, Contactless);

    type Currency is (
        HUF,
        NOK,
        CHF,
        GBP,
        EUR,
        PLN
    );
    for Currency use (
        HUF => 348,
        NOK => 578,
        CHF => 756,
        GBP => 826,
        EUR => 978,
        PLN => 985
    );

    type Interaction_Type is (
        None, -- No change of the cardholder display, no-op

        -- Cardholder messages defined by EMV®
        Approved,
        Voice_Auth_Required, -- aka "Call your bank"
        Card_Error,
        Declined,
        Incorrect_PIN,
        Insert_Card,
        Please_Wait,
        Processing_Error,
        Remove_Card,
        Use_Chip_Reader,
        Use_Mag_Stripe,
        Try_Again,

        -- Cardholder messages
        Welcome,
        Present_Card,
        Processing,
        Card_Read_Ok_Remove_Card,
        Please_Insert_Or_Swipe_Card,
        Please_Present_One_Card_Only,
        Approved_Please_Sign,
        Authorising_Please_Wait,
        Insert_Swipe_Or_Try_Another_Card,
        Please_Insert_Card,
        Clear, -- Clear display
        See_Phone_for_Instructions,
        Present_Card_Again,

        -- Used by nexo FAST, but not defined
        Enter_PAN,
        Enter_Expiry_Date,
        CVD_Presence,
        CVD,
        DCC_Confirmation,
        Supplementary_Amount_Not_Allowed,
        Cashback_Not_Allowed,
        Cashback_Amount_Too_High,
        Payment_Amount_Too_Low_For_Cashback,
        Transaction_Amount_Is_Out_Of_Range,
        Receipt_Printing_Failed,
        Terminal_Managment_In_Progress,
        Force_Transaction_Approval,
        Missing_Parameters,

        -- Attendant messages
        Request_Signature,

        -- Cardholder messages
        Card_Wrong_Way_Or_No_Chip,
        Read_Error,
        Msg_Amount,
        Max_Amount,
        Enter_PIN, -- Special ID, it has 3 wordings
        Enter,
        Amount_Authorised,
        Left_to_be_Paid,
        Transaction_Aborted,
        Payment_Approved_Cashback_Declined,
        Chip_Error_Re_Enter_PIN,
        Present_Card_Or_Use_Mag_Stripe,
        Insert_Or_Present_Card,
        Insert_Or_Swipe_Card,
        No_PIN,
        Different_Choice,
        Choose_Application,
        Amount_Esitmated,
        Final_Amount,
        Amount_Increment,
        Amount_Decremnt,
        Printer_Out_Of_Order,
        Tip,
        Cashback,
        Payment,
        Total,

        -- Sale System Notification
        SSN_Card_Removal_Requested,
        SSN_Card_Removed,
        SSN_Request_Signature,
        SSN_Receipt_Printing_Failed
    );
    for Interaction_Type use (
        None                                => 16#00#,
        Approved                            => 16#03#,
        Voice_Auth_Required                 => 16#04#,
        Card_Error                          => 16#06#,
        Declined                            => 16#07#,
        Incorrect_PIN                       => 16#0a#,
        Insert_Card                         => 16#0b#,
        Please_Wait                         => 16#0e#,
        Processing_Error                    => 16#0f#,
        Remove_Card                         => 16#10#,
        Use_Chip_Reader                     => 16#11#,
        Use_Mag_Stripe                      => 16#12#,
        Try_Again                           => 16#13#,
        Welcome                             => 16#14#,
        Present_Card                        => 16#15#,
        Processing                          => 16#16#,
        Card_Read_Ok_Remove_Card            => 16#17#,
        Please_Insert_Or_Swipe_Card         => 16#18#,
        Please_Present_One_Card_Only        => 16#19#,
        Approved_Please_Sign                => 16#1a#,
        Authorising_Please_Wait             => 16#1b#,
        Insert_Swipe_Or_Try_Another_Card    => 16#1c#,
        Please_Insert_Card                  => 16#1d#,
        Clear                               => 16#1e#,
        See_Phone_for_Instructions          => 16#20#,
        Present_Card_Again                  => 16#21#,
        Enter_PAN                           => 16#b0#,
        Enter_Expiry_Date                   => 16#b1#,
        CVD_Presence                        => 16#b2#,
        CVD                                 => 16#b3#,
        DCC_Confirmation                    => 16#b4#,
        Supplementary_Amount_Not_Allowed    => 16#b5#,
        Cashback_Not_Allowed                => 16#b6#,
        Cashback_Amount_Too_High            => 16#b7#,
        Payment_Amount_Too_Low_For_Cashback => 16#b8#,
        Transaction_Amount_Is_Out_Of_Range  => 16#b9#,
        Receipt_Printing_Failed             => 16#ba#,
        Terminal_Managment_In_Progress      => 16#bb#,
        Force_Transaction_Approval          => 16#bc#,
        Missing_Parameters                  => 16#bd#,
        Request_Signature                   => 16#be#,
        Card_Wrong_Way_Or_No_Chip           => 16#c0#,
        Read_Error                          => 16#c1#,
        Msg_Amount                          => 16#c2#,
        Max_Amount                          => 16#c3#,
        Enter_PIN                           => 16#c4#,
        Enter                               => 16#c5#,
        Amount_Authorised                   => 16#c6#,
        Left_to_be_Paid                     => 16#c7#,
        Transaction_Aborted                 => 16#c9#,
        Payment_Approved_Cashback_Declined  => 16#d1#,
        Chip_Error_Re_Enter_PIN             => 16#d3#,
        Present_Card_Or_Use_Mag_Stripe      => 16#d4#,
        Insert_Or_Present_Card              => 16#d5#,
        Insert_Or_Swipe_Card                => 16#d9#,
        No_PIN                              => 16#da#,
        Different_Choice                    => 16#db#,
        Choose_Application                  => 16#dc#,
        Amount_Esitmated                    => 16#dd#,
        Final_Amount                        => 16#de#,
        Amount_Increment                    => 16#df#,
        Amount_Decremnt                     => 16#e0#,
        Printer_Out_Of_Order                => 16#e1#,
        Tip                                 => 16#e2#,
        Cashback                            => 16#e3#,
        Payment                             => 16#e4#,
        Total                               => 16#e5#,
        SSN_Card_Removal_Requested          => 16#f0#,
        SSN_Card_Removed                    => 16#f1#,
        SSN_Request_Signature               => 16#f2#,
        SSN_Receipt_Printing_Failed         => 16#f3#
    );

    subtype Cardholder_Message is Interaction_Type range None .. Present_Card_Again;

    type Contactless_Indicator_Status_Type is (
        None,
        Not_Ready,
        Idle,
        Ready_to_Read,
        Processing,
        Card_Read_Successfully,
        Processing_Error
    );

    type Language is (Bulgarian, Czech, Danish, Dutch, English, Estonian,
        Finnish, French, German, Greek, Hungarian, Icelandic, Italian, Latvian,
        Lithuanian, Maltese, Norwegian, Polish, Portuguese, Romanian, Slovak,
        Slovenian, Spanish, Swedish);
    -- Only languages mentioned in Nexo v.3.3 section 14.1 are listed

    type Value_Qualifier_Type is (None, UI_Amount, UI_Balance);

    type Processing_Status_Type is record
        Technology_Selection_Non_Fallback_Mode,
        Building_Candidate_List_Using_PSE,
        Building_Candidate_List_Using_List_od_AID,
        Final_App_Selection_for_EMV,
        App_Profile_Selection_for_EMV,
        App_Initialisation_And_ODA_Method_Determined_for_EMV,
        App_Initialisation_From_First_Decode_AFL_Entry_for_EMV,
        Initial_ODA,
        Cardholder_Verification,
        Processing_Restrictions,
        Terminal_Risk_Management,
        Terminal_Action_Analysis,
        First_Generate_AC,
        Online_Request_Outcome,
        Terminal_Action_Analysis_Unable_to_Go_Online,
        Issuer_Authentication,
        Issuer_Script_Processing_Before_2nd_Generate_AC,
        Second_Generate_AC,
        Issuer_Script_Processing_After_2nd_Generate_AC,
        Transaction_Completion_for_EMV_Chip,
        Technology_Selection_Fallback_Mode,
        Card_Product_Selection_for_Non_Chip,
        App_Profile_Selection_for_Non_Chip,
        Full_Mag_Stripe_Or_Manual_Entry,
        CVM_for_Mag_Stripe,
        Online_Request_Outcome_for_Mag_Stripe_Or_Manual_Entry,
        Transaction_Completion_for_Non_Chip,
        Transaction_Completion_for_Contactless
        : Boolean;
    end record;
    for Processing_Status_Type'Size use 8 * 4;
    for Processing_Status_Type use record
        Technology_Selection_Non_Fallback_Mode                 at 0 range 7 .. 7;
        Building_Candidate_List_Using_PSE                      at 0 range 6 .. 6;
        Building_Candidate_List_Using_List_od_AID              at 0 range 5 .. 5;
        Final_App_Selection_for_EMV                            at 0 range 4 .. 4;
        App_Profile_Selection_for_EMV                          at 0 range 3 .. 3;
        App_Initialisation_And_ODA_Method_Determined_for_EMV   at 0 range 2 .. 2;
        App_Initialisation_From_First_Decode_AFL_Entry_for_EMV at 0 range 1 .. 1;
        Initial_ODA                                            at 0 range 0 .. 0;
        Cardholder_Verification                                at 1 range 7 .. 7;
        Processing_Restrictions                                at 1 range 6 .. 6;
        Terminal_Risk_Management                               at 1 range 5 .. 5;
        Terminal_Action_Analysis                               at 1 range 4 .. 4;
        First_Generate_AC                                      at 1 range 3 .. 3;
        Online_Request_Outcome                                 at 1 range 2 .. 2;
        Terminal_Action_Analysis_Unable_to_Go_Online           at 1 range 1 .. 1;
        Issuer_Authentication                                  at 1 range 0 .. 0;
        Issuer_Script_Processing_Before_2nd_Generate_AC        at 2 range 7 .. 7;
        Second_Generate_AC                                     at 2 range 6 .. 6;
        Issuer_Script_Processing_After_2nd_Generate_AC         at 2 range 5 .. 5;
        Transaction_Completion_for_EMV_Chip                    at 2 range 4 .. 4;
        Technology_Selection_Fallback_Mode                     at 2 range 3 .. 3;
        Card_Product_Selection_for_Non_Chip                    at 2 range 2 .. 2;
        App_Profile_Selection_for_Non_Chip                     at 2 range 1 .. 1;
        Full_Mag_Stripe_Or_Manual_Entry                        at 2 range 0 .. 0;
        CVM_for_Mag_Stripe                                     at 3 range 7 .. 7;
        Online_Request_Outcome_for_Mag_Stripe_Or_Manual_Entry  at 3 range 6 .. 6;
        Transaction_Completion_for_Non_Chip                    at 3 range 5 .. 5;
        Transaction_Completion_for_Contactless                 at 3 range 4 .. 4;
    end record;

    type UI_Parameters is record
        Id : Cardholder_Message;
        Contactless_Indicator_Status : Contactless_Indicator_Status_Type;
        Hold_Time : Hold_Time_Type;
        Language_Preference : Language;
        -- NEXO: It's claimed to not to be used by nexo in ..., but it's set in 107-25.

        Value_Qualifier : Value_Qualifier_Type;
        Value : Amount;
        Currency_Code : Currency;
    end record;

    type Terminal_Transaction_Data is record
        Acquirer_Pre_Selected,
        Cardholder_Language_Is_Selected,
        Application_Initialised,
        Supplementary_Amount_Confirmed,
        Transaction_Amount_Entered,
        Cardholder_Requested_Choice_of_Application,
        Cardholder_Requested_Change_of_Application,
        Cardholder_Accepted_Selected_Application,
        Cardholder_Selected_Application_of_Choice,
        Change_Application_Allowed,
        EEA_Identified_Card,
        Attendant_Forced_Transaction_Online,
        Fallback_Flag,
        Unable_to_Go_Online,
        Exception_File_Check_Performed,
        Exception_File_Match,
        Continue,
        Confirmation_by_Card,
        Candidate_List_Has_One_Entry,
        PIN_Pad_Not_Working
        : Boolean := False;

        Amount_Authorised_Binary, -- 81
        Amount_Other_Binary
        : Binary_Amount := 0;

        Transaction_Amount,
        Cashback_Amount,
        Supplementary_Amount,
        Amount_Authorised_Numeric,
        Amount_Other_Numeric
        : Amount := 0;

        Pre_Selected_Acquirer_Number : Acquirer_Number := 0; -- C9

        Transaction_Result  : Transaction_Result_Type := None; -- D2
        Nok_Reason          : Nok_Reason_Type         := None; -- C5
        Kernel_Id           : Kernel_Id_Type          := None;
        Technology_Selected : Technology_Type         := None;

        Processing_Status : Processing_Status_Type := (others => False);

        Transaction_Currency_Code : Currency; -- DF47
        Transaction_Currency_Exponent : Currency_Exponent; -- 5F36

        -- UI_Parameters_for_Outcome: UI_Parameters;
    end record
        with
            dynamic_predicate =>
                (if Terminal_Transaction_Data.Acquirer_Pre_Selected then
                    Terminal_Transaction_Data.Pre_Selected_Acquirer_Number /= 0 else
                    Terminal_Transaction_Data.Pre_Selected_Acquirer_Number = 0) and then
                (case Terminal_Transaction_Data.Transaction_Currency_Code is
                    when HUF => Terminal_Transaction_Data.Transaction_Currency_Exponent = 0,
                    -- HUF is a very special currency it has exponent 2 but it is always displayed as if exponent was 0
                    when NOK .. PLN => Terminal_Transaction_Data.Transaction_Currency_Exponent = 2) and then
                Terminal_Transaction_Data.Amount_Authorised_Numeric = Amount (Terminal_Transaction_Data.Amount_Authorised_Binary) and then
                Terminal_Transaction_Data.Amount_Other_Numeric = Amount (Terminal_Transaction_Data.Amount_Other_Binary);

end;
