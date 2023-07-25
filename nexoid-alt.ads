with Nexoid.Common;

package Nexoid.Alt is

   use Nexoid.Common;

   type Currency is (
      CZK, -- Czech koruna
      DKK, -- Danish krone
      HUF, -- Hungarian forint
      ISK, -- Icelandic króna
      NOK, -- Norwegian krone
      SEK, -- Swedish krona
      CHF, -- Swiss franc
      GBP, -- Pound sterling
      RON, -- Romanian leu
      BGN, -- Bulgarian lev
      EUR, -- Euro
      PLN  -- Polish złoty
   );
   -- All ISO 4217 currencies implicitly mentioned by supported languages.
   -- Source: Nexo FAST v3.3, sections 14.2.2-14.2.24

   type Kernel_Id_Enum is (
      Default,  -- The kernel is associated with the corresponding ADF Name
      C1,       -- Visa Asia/Pacific (?)
      C2,       -- PayPass (MasterCard, maestro, ...)
      C3,       -- payWave (Visa, Visa electron, V-PAY, ...)
      C4,       -- Expresspay (American Express)
      C5,       -- JCB
      C6,       -- Discover
      C7,       -- Union Pay (CUP, UnionPay International)
      IK,       -- Interac (Canada)
      EK,       -- EPAL (Australia)
      RK,       -- RuPay (India)
      GK,       -- Gemalto PURE
      PB,       -- PagoBANCOMAT (Italy)
      WK,       -- Reserved for WISE
      BK,       -- Reserved for CPACE
      GiroCard, -- Girocard Scheme (represented by Euro Kartensysteme GmbH) <sabine.sieberling@eurokartensysteme.de>
      TROY,     -- TROY <sozen@bkm.com.tr>
      RuPay,    -- National Payment Corporation of India <rupay@npci.org.in>
      SAMA,     -- Saudi Arabian Monetary Authority <aalrasheed@sama.gov.sa>
      CPACE,    -- European Card Payment Cooperation AV <carmencarnero@sistemapay.es>
      TRANS,    -- Trans Commerce, Inc. <davedenney@comcast.net>
      PURE,     -- PURE (by Thales DIS) <pure-contact@thalesgroup.com>
      WLA,      -- White Label Alliance (by IDEMIA) <mario.oura@idemia.com>
      E,        -- EMV Contact kernel
      M,        -- Magnetic stripe and manual entry kernel
      SK,       -- SIBS (Portugal) Deprecated in favor of SB
      DOM,      -- Domestic kernel
      SB        -- SIBS MB (MULTIBANCO, Portugal)
   );
   -- Kernel Id's found by searching internet, if you find more please add it here

   subtype Kernel_Id_Enum_Nexo is Kernel_Id_Enum
      with dynamic_predicate =>
            Kernel_Id_Enum_Nexo in C1 .. C7 | E | M | GiroCard | CPACE;
   -- Kernel Id's specified by Nexo, default value none (16#00#) is ommitted,
   -- because it is never correct to use it regardless of what the spec says.
   -- Source: Nexo FAST v3.3 section 13.3.105

   type Kernel_Id_Length is range 1 .. 3; -- TODO: Larger sizes are underdefined and thus not supported
   type Kernel_Id_Bytes is array (Kernel_Id_Length range <>) of Byte;
   type Kernel_Usage_Region is (Domestic, International);
   type Kernel_Coding is (Proprietary, EMV);
   type Short_Kernel_Id_Type is range 0 .. 2**6  - 1;
   type Kernel_Id_Record (Region : Kernel_Usage_Region;
                          Coding : Kernel_Coding;
                          Size   : Kernel_Id_Length) is
      record
         Short_Kernel_Id : Short_Kernel_Id_Type;
         case Region is
            when Domestic =>
               case Coding is
                  when Proprietary =>
                     Extended_Kernel_Id : Kernel_Id_Bytes (2 .. Size);
                  when EMV =>
                     Currency_Code      : Currency;
               end case;
            when International =>
               null;
         end case;
      end record;
   -- Source: EMV Book B v2.11, table 3-4 and 3-5
   -- Source: EMV Book B v2.11, requirement 3.3.2.5 C
   -- Source: Nexo FAST v3.3, note 163-10

   function Convert (C : Kernel_Id_Bytes) return Kernel_Id_Record
      with
         Pre => C'Length = 1 or else C'Length = 3;
   function Convert (B : Kernel_Id_Enum) return Kernel_Id_Bytes is
      (case B is
         when Default .. DOM => (1 => Byte (Kernel_Id_Enum'Enum_Rep (B))),
         when SB => (16#c1#, 16#4d#, 16#42#));



   type Procedure_Result is (Ok, Nok);

   type Outcome_Type is (
      None,
      Approved,
      Declined,
      Online_Request,
      Try_Another_Interface,
      End_Application,
      Select_Next,
      Try_Again
   );

   type Nok_Reason_Type is (None, Cancelled, Card_blocked, Card_Missing,
      Chip_Error, Data_Error, Empty_list, Conditions_of_use_not_satisfied,
      Missing_data, No_card_inserted, No_profile, Not_Accepted, Timeout,
      Aborted, Fallback_Prohibited, Configuration_Error, CAM_Failed,
      Kernel_Error, Technical_Error, Amount_Error, Delivery_Error,
      Data_Entry_Error, Original_Transaction_Not_Found, No_permission,
      Test_Card_Not_Allowed, Not_Implemented, Technology_not_supported);

   type Processing_Status_Type is
      record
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
   for Processing_Status_Type use
      record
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

   type Service_Settings_Type is
      record
         Automatic_App_Selection : Boolean;
      end record;

   Outcome : Outcome_Type := None;
   Nok_Reason : Nok_Reason_Type := None;
   Cardholder_Requested_Change_of_Application : Boolean := False;
   DCC_Accepted_by_Cardholder : Boolean := False;
   Processing_Status : Processing_Status_Type := (others => False);
   Service_Settings : Service_Settings_Type := (others => False);
   Result : Procedure_Result;

end;
