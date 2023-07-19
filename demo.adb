with Ada.Text_IO, Nexoid.Types;
use Ada.Text_IO, Nexoid.Types;

procedure Demo is
   Tmp : Terminal_Transaction_Data := (
     Transaction_Currency_Code => EUR,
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
   Tmp.Transaction_Amount := 100;
   Tmp.Acquirer_Pre_Selected := True;
   Tmp.Pre_Selected_Acquirer_Number := 34;
   Tmp.Processing_Status.Technology_Selection_Non_Fallback_Mode := True;
   Tmp.Processing_Status.Initial_ODA := True;
   Tmp.Processing_Status.Issuer_Authentication := True;
   Tmp.Amount_Authorised_Numeric := Tmp.Transaction_Amount;
   Tmp.Amount_Authorised_Binary := Binary_Amount (Tmp.Amount_Authorised_Numeric);

   Put_TTD (Tmp);
end;
