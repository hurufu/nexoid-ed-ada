with Ada.Text_IO, Nexoid.Alt;
use Ada.Text_IO, Nexoid.Alt;

procedure Functional is
   K : constant Kernel_Id_Enum := SB;
   R : constant Kernel_Id_Record := (
      Variant => Extended,
      Domestic => True,
      Proprietary => False,
      Short_Kernel_Id => 24,
      Currency_Code => CHF);

   procedure Print_Bytes (B : Kernel_Id_Bytes) is
   begin
      Put_Line ("Array:  "  & B'Image);
   end;

   procedure Print_Record (R : Kernel_Id_Record) is
   begin
      Put_Line ("Record: " & R'Image);
   end;

   procedure Print_Enum (E : Kernel_Id_Enum) is
   begin
      Put_Line ("Enum:   " & E'Image);
   end;
begin
   Print_Enum (K);
   Print_Record (Convert (K));
   Print_Bytes (Convert (K));

   Print_Enum (Convert (R));
   Print_Record (R);
   Print_Bytes (Convert (Convert (R)));
end;
