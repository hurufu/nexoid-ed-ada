with Nexoid.Alt, Nexoid.Terminal_Transaction_Data;

package Nexoid.EMV_Chip is

   use Nexoid.Alt, Nexoid.Terminal_Transaction_Data;

   procedure L1_Reset_Chip
      with
         Global => (Output => (Nok_Reason,
                               Result)),
         Pre  => Nok_Reason = None and then
                 Result     = Ok,
         Post => Nok_Reason in None | Card_Missing | Chip_Error and then
                 Result     in Ok | Nok and then
                (if Result = Nok then
                    Nok_Reason in Card_Missing | Chip_Error
                 else
                    Nok_Reason = None);

end;
