with Ada.Text_IO, Nexoid.FAST, Nexoid.Alt;
use Ada.Text_IO, Nexoid.FAST, Nexoid.Alt;

procedure Ed is
begin
   Outcome                                    := None;
   Nok_Reason                                 := None;
   Cardholder_Requested_Change_of_Application := False;
   DCC_Accepted_by_Cardholder                 := False;
   Processing_Status                          := (others => False);
   Service_Settings                           := (others => False);

   if Final_Selection_for_EMV_Chip = Ok then
      Put_Line ("Ok");
   else
      Put_Line ("Nok");
   end if;
end;
