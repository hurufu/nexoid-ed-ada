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
   subtype Short_Kernel_Id_Bytes is Kernel_Id_Bytes (1 .. 1);

   type Currency_Binary is new Currency;
   for Currency_Binary use (
      CZK => 203,
      DKK => 208,
      HUF => 348,
      ISK => 352,
      NOK => 578,
      SEK => 752,
      CHF => 756,
      GBP => 826,
      RON => 946,
      BGN => 975,
      EUR => 978,
      PLN => 985
   );
   -- TODO: Define BCD format for Currency codes

   type Kernel_Id_Enum_Packed is new Kernel_Id_Enum;
   for Kernel_Id_Enum_Packed use (
      Default  => 16#00#,

      -- 16#01# .. 16#0F# Reserved for EMV L2 kernel
      C1       => 16#01#,
      C2       => 16#02#,
      C3       => 16#03#,
      C4       => 16#04#,
      C5       => 16#05#,
      C6       => 16#06#,
      C7       => 16#07#,

      -- 16#10# .. 16#1F# Reserved for international non EMVCo kernels
      IK       => 16#10#,
      EK       => 16#11#,
      RK       => 16#12#,
      GK       => 16#13#,
      PB       => 16#14#,
      WK       => 16#16#,
      BK       => 16#17#,

      -- 16#2a# .. 16#31# Registered in public EMVCo database
      GiroCard => 16#2a#,
      TROY     => 16#2b#,
      RuPay    => 16#2c#,
      SAMA     => 16#2d#,
      CPACE    => 16#2e#,
      TRANS    => 16#2f#,
      PURE     => 16#30#,
      WLA      => 16#31#,

      E        => 16#3e#,
      M        => 16#3f#,

      SK       => 16#c1#,

      -- 16#f0# .. 16#ff# Reserved for domestic application kernels
      DOM      => 16#f0#,

      SB       => 16#424DC1# -- WARNING: Bytes reversed due to endianness
   );
   for Kernel_Id_Enum_Packed'Size use Kernel_Id_Length'Last * 8;

   type Kernel_Usage_Region is (Domestic, International);
   type Kernel_Coding is (Proprietary, EMV);
   type Short_Kernel_Id_Type is range 0 .. 2**6  - 1;
   type Kernel_Id_Record  is
      record
         Region          : Kernel_Usage_Region;
         Coding          : Kernel_Coding;
         Short_Kernel_Id : Short_Kernel_Id_Type;
      end record;
   -- TODO: This record doesn't capture Kernel Id type as defined in the specification
   -- Source: EMV Book B v2.11, table 3-4 and 3-5
   -- Source: EMV Book B v2.11, requirement 3.3.2.5 C
   -- Source: Nexo FAST v3.3, note 163-10

   function Convert (C : Short_Kernel_Id_Bytes) return Kernel_Id_Record is
      (Region          => (if (C (C'First) and 16#80#) > 0 then Domestic else International),
       Coding          => (if (C (C'First) and 16#40#) > 0 then Proprietary else EMV),
       Short_Kernel_Id => Short_Kernel_Id_Type (C (C'First) and 16#3f#));

   function Convert (B : Kernel_Id_Enum) return Kernel_Id_Bytes is
      (case B is
         when Default .. DOM => (1 => Byte (Kernel_Id_Enum_Packed'Enum_Rep (Kernel_Id_Enum_Packed (B)))),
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

   type Nok_Reason_Type is (None, Cancelled, Card_Blocked, Card_Missing,
      Chip_Error, Data_Error, Empty_list, Conditions_of_Use_Not_Satisfied,
      Missing_Data, No_Card_Inserted, No_Profile, Not_Accepted, Timeout,
      Aborted, Fallback_Prohibited, Configuration_Error, CAM_Failed,
      Kernel_Error, Technical_Error, Amount_Error, Delivery_Error,
      Data_Entry_Error, Original_Transaction_Not_Found, No_Permission,
      Test_Card_Not_Allowed, Not_Implemented, Technology_Not_Supported);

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

   type Issuer_Code_Table_Index_Type is range 1 .. 10;

   type Application_Priority is mod 16;
   -- TODO: I also remember that it is possible to somehow defined biased integers... I also recall some presentation
   -- that demonstrates something similar..
   overriding function "<" (L, R : Application_Priority) return Boolean is (Integer(R + 15) < Integer(L + 15));
   -- TODO: How to prove that this relation generates totally ordered set?

   type Application_Priority_Indicator_Type is
      record
         Priority                         : Application_Priority := 0;
         Cardholder_Confirmation_Required : Boolean              := False;
      end record;
   function "<" (L, R : Application_Priority_Indicator_Type) return Boolean is (L.Priority < R.Priority);

   type AID is array (Positive range 1 .. 6) of Byte;
   type Application_Label_Type is new String (1 .. 16);

   type Extended_AID_Type is array (Positive range 1 .. 16) of Byte;
   type Selection_Type is (List_of_AID, PSE_Selection);
   type Candidate_Application (Selection : Selection_Type := PSE_Selection) is
      record
         Application_Priority_Indicator : Application_Priority_Indicator_Type;
         Application_Label              : Application_Label_Type              := "                ";
         Application_Preferred_Name     : Application_Label_Type              := "                ";
         Issuer_Code_Table_Index        : Issuer_Code_Table_Index_Type        := 1;
         EEA_Product_Identification     : String (1 .. 5)                     := "     ";
         Terminal_Priority_Indicator    : Byte                                := 0;
         case Selection is
            when List_of_AID =>
               DF_Name      : AID                      := (others => 0);
            when PSE_Selection =>
               ADF_Name     : AID                      := (others => 0);
               Kernel_Id    : Kernel_Id_Bytes (1 .. 1) := (1 => 16#01#);
               Terminal_AID : AID                      := (others => 0);
               Extended_AID : Extended_AID_Type        := (others => 0);
         end case;
      end record;
   function "<" (L, R : Candidate_Application) return Boolean is (
      L.Application_Priority_Indicator < R.Application_Priority_Indicator);

   type Candidate_List_Index is range 1 .. 100;
   type Candidate_List_Type is array (Candidate_List_Index) of Candidate_Application;

   type EEA_Product_Identification_Type is array (Positive range 1 .. 5) of Byte;

   -- TODO: Move globals somewhere ...
   Candidate_List : Candidate_List_Type := (
      (List_of_AID, (4,  True), "         Brand 1", "                ", 1, "     ", 0, (others => 0)),
      (List_of_AID, (2, False), "         Brand 2", "                ", 1, "     ", 0, (others => 0)),
      others => <>);
   Outcome : Outcome_Type := None;
   Nok_Reason : Nok_Reason_Type := None;
   Cardholder_Requested_Change_of_Application : Boolean := False;
   DCC_Accepted_by_Cardholder : Boolean := False;
   Processing_Status : Processing_Status_Type := (others => False);
   Service_Settings : Service_Settings_Type := (others => False);
   Result : Procedure_Result;
   EEA_Product_Identification : EEA_Product_Identification_Type;
   EEA_Identified_Card : Boolean := False;

   -- Terminal configuration
   type EEA_Process_Settings_Type is
      record
         Upfront_Button_On_Screen,                -- Contact and Ctls
         Automatic_App_Selection,                 -- Contact
         Offer_Override,                          -- Contact
         Prevent_Override_When_Single,            -- Contact
         Force_Choice_of_Application,             -- Ctls
         Force_Choice_of_Application_When_Single, -- Ctls
         Skip_Standard_Process
         : Boolean := False;
      end record;
   for EEA_Process_Settings_Type'Size use 2 * 8;
   for EEA_Process_Settings_Type use
      record
         Upfront_Button_On_Screen                at 0 range 7 .. 7;
         Automatic_App_Selection                 at 0 range 6 .. 6;
         Offer_Override                          at 0 range 5 .. 5;
         Prevent_Override_When_Single            at 0 range 4 .. 4;
         Force_Choice_of_Application             at 0 range 3 .. 3;
         Force_Choice_of_Application_When_Single at 0 range 2 .. 2;
         Skip_Standard_Process                   at 0 range 1 .. 1;
      end record;

   package EEA_Process_Settings_Type_Utils is new Type_Utils (EEA_Process_Settings_Type);
   EEA_Process_Settings : EEA_Process_Settings_Type_Utils.Optional := (True, (
         Upfront_Button_On_Screen                => True,
         Automatic_App_Selection                 => False,
         Offer_Override                          => False,
         Prevent_Override_When_Single            => False,
         Force_Choice_of_Application             => False,
         Force_Choice_of_Application_When_Single => False,
         Skip_Standard_Process                   => False));

   type Application_Selection_Registered_Proprietary_Data is array (Positive range <>) of Byte;
   ASRPD : Application_Selection_Registered_Proprietary_Data (2 .. 1);

   type EEA_Process_Type is (Exclusion, Priority_Setting);
   type EEA_Process_Table_Entry_Type is
      record
         Process               : EEA_Process_Type := Exclusion;
         For_Specific_AID,
         For_Product_Type      : Boolean          := False;
      end record;
   for EEA_Process_Table_Entry_Type'Size use 8;
   for EEA_Process_Table_Entry_Type use
      record
         For_Specific_AID at 0 range 0 .. 0;
         For_Product_Type at 0 range 1 .. 1;
         Process          at 0 range 4 .. 4;
      end record;
   -- This type isn't used, because it's too complex

   type Product_Type_Comparison_Value_Type is array (Positive range 1 .. 5) of Byte;

   package Application_Priority_Indicator_Type_Utils is new Type_Utils (Application_Priority_Indicator_Type);
   package AID_Type_Utils is new Type_Utils (AID);
   package Product_Type_Comparison_Value_Type_Utils is new Type_Utils (Product_Type_Comparison_Value_Type);

   type EEA_Process_Table_Entry (Process : EEA_Process_Type := Exclusion) is
      record
         Card_AID                          : AID_Type_Utils.Optional;
         Product_Type_Comparison_Value,
         Product_Type_Mask                 : Product_Type_Comparison_Value_Type_Utils.Optional;
         case Process is
            when Priority_Setting =>
               Terminal_Priority_Indicator : Application_Priority_Indicator_Type_Utils.Optional;
            when Exclusion =>
               null;
         end case;
      end record
         with dynamic_predicate => not (Product_Type_Comparison_Value.Exist xor Product_Type_Mask.Exist);

   type EEA_Process_Table_Index is range 1 .. 50;
   type EEA_Process_Table_Type is array (EEA_Process_Table_Index range <>) of EEA_Process_Table_Entry;
   EEA_Process_Table : EEA_Process_Table_Type := (
      (Process  => Exclusion,
       Card_AID => (Exist => True, V => (others => 0)),
       Product_Type_Comparison_Value => (Exist => False),
       Product_Type_Mask             => (Exist => False)),
      (Process  => Exclusion,
       Card_AID => (Exist => True, V => (others => 0)),
       Product_Type_Comparison_Value => (Exist => False),
       Product_Type_Mask             => (Exist => False)));

end;
