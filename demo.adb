with Ada.Text_IO, Nexoid.Types;
use Ada.Text_IO, Nexoid.Types;

procedure Demo is
   T : Terminal_Transaction_Data := (
     Transaction_Currency_Code     => EUR,
     Transaction_Currency_Exponent => 2,
     others => <>
   );

   subtype Processing_Status_Bytes is Byte_Array (1 .. Processing_Status_Type'Size / Byte'Size);
   function Convert (P : Processing_Status_Type) return Processing_Status_Bytes is
      R : constant Processing_Status_Bytes;
      for R'Address use P'Address;
      pragma Import (Convention => Ada, Entity => R);
   begin
      return R;
   end;

   procedure Put_TTD (TTD : Terminal_Transaction_Data) is
   begin
      Put_Line (TTD'Image);
      Put_Line (Convert (TTD.Processing_Status)'Image);
   end;

begin
   T.Transaction_Amount            := 100;
   T.Acquirer_Pre_Selected         := True;
   T.Pre_Selected_Acquirer_Number  := 34;
   T.Amount_Authorised_Numeric     := T.Transaction_Amount;
   T.Amount_Authorised_Binary      := Binary_Amount (T.Amount_Authorised_Numeric);
   T.Processing_Status             := (@ with delta
      Technology_Selection_Non_Fallback_Mode => True,
      Initial_ODA                            => True,
      Issuer_Authentication                  => True
   );

   Put_TTD (T);
end;
