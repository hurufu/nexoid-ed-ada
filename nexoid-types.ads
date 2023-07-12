package Nexoid.Types
    with pure
is

    type Acquirer_Number is range 0 .. 99; -- N2
    type Currency_Exponent is range 0 .. 9; -- N1
    type Amount is range 0 .. 999_999_999_999;  -- N12
    type Binary_Amount is mod 2 ** 32; -- B4
    type Hold_Time_Type is range 0 .. 999_999; -- N6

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

    type Kernel_ID_Type is (None, C1, C2, C3, C4, C5, C6, C7, GiroCard, CPACE, E, M);
    for Kernel_ID_Type use (None => 0, C1 => 1, C2 => 2, C3 => 3, C4 => 4,
        C5 => 5, C6 => 6, C7 => 7, GiroCard => 16#2A#, CPACE => 16#2E#,
        E => 16#3E#, M => 16#3F#);

    type Kernel_Mode_Type is (None, Full, Extract_PAN);

    type Technology_Type is (None, EMV_Chip, Magnetic_Stripe, Manual_Entry,
        Non_EMV_Chip, Fallback, Contactless);

    type Currency_Alpha3 is (EUR, PLN, CHF, GBP, HUF, NOK);

    type Cardholder_Message is (None, Approved, Voice_Auth_Required, Card_Error,
        Declined, Incorrect_PIN, Insert_Card, Please_Wait, Processing_Error,
        Remove_Card, Use_Chip_Reader, Use_Mag_Stripe, Try_Again, Welcom,
        Present_Card, Processing, Card_Read_Ok_Remove_Card,
        Please_insert_Or_Swipe_Card, Please_Present_One_Card_Only,
        Approved_Please_Sign, Authorising_Please_Wait,
        Insert_Swipe_Or_Try_Another_Card, Please_Insert_Card, Clear,
        See_Phone_for_Instructions, Present_Card_Again,
        Card_Wrong_Way_Or_No_Chip, Read_Error, Msg_Amount, Max_Amount,
        Enter_PIN, Enter, Amount_Authorised, Left_to_Be_Paid,
        Transaction_Aborted, Payment_Approved_Cashback_Declined,
        Chip_Error_Re_Enter_PIN, Present_Card_Or_Use_Mag_Strip,
        Insert_Or_Present_Card, Insert_Or_Swipe_Card, No_PIN, Different_Choice,
        Choose_Application, Amount_Esitmated, Final_Amount, Amount_Increment,
        Amount_Decremnt, Printer_Out_Of_Order, Tip, Cashback, Payment, Total,
        Enter_PAN, Enter_Expiry_Date, CVD_Presence, CVD, DCC_Confirmation,
        Supplementary_Amount_Not_Allowed, Cashback_Not_Allowed,
        Cashback_Amount_Too_High, Payment_Amount_Too_Low_For_Cashback,
        Transaction_Amount_Is_Out_Of_Range, Request_Signature,
        Receipt_Printing_Failed, Terminal_Managment_In_Progress,
        Force_Transaction_Approval, Missing_Parameters,
        UI_Parameters_for_Outcome, UI_Parameters_for_Restart,
        UI_Parameters_for_Completion, Decline_Display_Message, Selected_Service,
        Msg_Cardholder_Message, Nok_Reason,
        UI_Parameters_for_Outcome_Status_Only, Application_Label_Displayed,
        Payment_Amount, Command_Key_Enter_Label,
        Transaction_Currency_Code_Alpha3, Transaction_Amount,
        Command_Key_Change_Application_Label, Cashback_Amount,
        Supplementary_Amount, Command_Key_PIN_Bypass_Label,
        Search_Transaction_Result_List, Update_Pre_Auth_Total_Amount, Minus,
        Transaction_Currency_Exponent, Status,
        Sale_System_Card_Removal_Requested, Sale_System_Card_Removed,
        Sale_System_Request_Signature, Sale_System_Receipt_Printing_Failed);

    type Contactless_Indicator_Status_Type is (None, Not_Ready, Idle,
        Ready_to_Read, Processing, Card_Read_Successfully, Processing_Error);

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

    type UI_Parameters is record
        Id: Cardholder_Message;
        Contactless_Indicator_Status: Contactless_Indicator_Status_Type;
        Hold_Time: Hold_Time_Type;
        Language_Preference: Language; -- NEXO: It's claimed to not to be used by nexo in ..., but it's set in 107-25.
        Value_Qualifier: Value_Qualifier_Type;
        Value: Amount;
        Currency_Code: Currency_Alpha3;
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
        : Boolean;

        Transaction_Currency_Code_Alpha3: Currency_Alpha3; -- DF47
        Transaction_Currency_Exponent: Currency_Exponent; -- 5F36
        Amount_Authorised_Binary : Binary_Amount; -- 81

        Transaction_Amount,
        Cashback_Amount,
        Supplementary_Amount,
        Amount_Authorised_Numeric
        : Amount;

        Pre_Selected_Acquirer_Number: Acquirer_Number := 0; -- C9
        Transaction_Result: Transaction_Result_Type; -- D2
        Nok_Reason: Nok_Reason_Type; -- C5

        Kernel_Id: Kernel_Id_Type;
        Technology_Selected: Technology_Type;
        Processing_Status: Processing_Status_Type;

        UI_Parameters_for_Outcome: UI_Parameters;
    end record
        with
            Dynamic_Predicate =>
                Terminal_Transaction_Data.Acquirer_Pre_Selected and then
                Terminal_Transaction_Data.Pre_Selected_Acquirer_Number /= 0
        ;


end;
