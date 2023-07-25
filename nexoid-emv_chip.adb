package body Nexoid.EMV_Chip
   with SPARK_Mode => Off
is

   type Reset_Chip_Result is mod 3;
   Reset_Chip_Counter : Reset_Chip_Result := 2;

   procedure L1_Reset_Chip is
   begin
      Reset_Chip_Counter := @ + 1;
      case Reset_Chip_Counter is
         when 0 =>
            Result     := Ok;
            Nok_Reason := None;
         when 1 =>
            Result     := Nok;
            Nok_Reason := Card_Missing;
         when 2 =>
            Result     := Nok;
            Nok_Reason := Chip_Error;
      end case;
   end;

end;
