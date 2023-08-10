with Ada.Text_IO, Nexoid.FAST, Nexoid.Alt, Nexoid.Terminal_Transaction_Data;
use Ada.Text_IO, Nexoid.FAST, Nexoid.Alt, Nexoid.Terminal_Transaction_Data;

procedure Ed is
begin
   Outcome                                    := None;
   Nok_Reason                                 := None;
   Cardholder_Requested_Change_of_Application := False;
   DCC_Accepted_by_Cardholder                 := False;
   Processing_Status                          := (others => False);
   Service_Settings                           := (others => False);
   Result                                     := Ok;
   EEA_Product_Identification                 := (others => ' ');

   Final_Selection_for_EMV_Chip;
   if Result = Ok then
      Put_Line ("Ok");
   else
      Put_Line ("Nok");
   end if;
end;
