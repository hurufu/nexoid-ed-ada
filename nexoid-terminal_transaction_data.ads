with Nexoid.Alt;

package Nexoid.Terminal_Transaction_Data is
   use Nexoid.Alt;

   package ASRPD renames Application_Selection_Registered_Proprietary_Data;

   Kernel_Id : Kernel_Id_Enum_Nexo;
   -- DF810C
   -- Contains a value that uniquely identifies each Kernel. There is one
   -- occurrence of this data object for each Kernel in the Reader.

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

   EEA_Process_Settings : EEA_Process_Settings_Type_Utils.Optional := (True, (
         Upfront_Button_On_Screen                => True,
         Automatic_App_Selection                 => False,
         Offer_Override                          => False,
         Prevent_Override_When_Single            => False,
         Force_Choice_of_Application             => False,
         Force_Choice_of_Application_When_Single => False,
         Skip_Standard_Process                   => False));

   EEA_Process_Table : EEA_Process_Table_Type := (
      (Process  => Exclusion,
       Card_AID => (Exist => True, V => (others => 0)),
       Product_Type_Comparison_Value => (Exist => False),
       Product_Type_Mask             => (Exist => False)),
      (Process  => Exclusion,
       Card_AID => (Exist => True, V => (others => 0)),
       Product_Type_Comparison_Value => (Exist => False),
       Product_Type_Mask             => (Exist => False)));

   Card_Data_ASRPD : ASRPD.Table (2 .. 1);
   -- TODO: Move to Card Data package

end;
