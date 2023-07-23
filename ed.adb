with Ada.Text_IO, Nexoid.FAST, Nexoid.Alt;
use Ada.Text_IO, Nexoid.FAST, Nexoid.Alt;

procedure Ed is
begin
   if Final_Selection_for_EMV_Chip = Ok then
      Put_Line ("Ok");
   else
      Put_Line ("Nok");
   end if;
end;
