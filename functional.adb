with Ada.Text_IO, Nexoid.Alt;
use Ada.Text_IO, Nexoid.Alt;

procedure Functional is
   procedure Print_Kernel_Id_Bytes (B : Kernel_Id_Bytes) is
      E : constant Kernel_Id_Enum   := Convert (B);
      R : constant Kernel_Id_Record := Convert (B);
   begin
      Put_Line ("Bytes:  " & B'Image);
      Put_Line ("Enum:   " & E'Image);
      Put_Line ("Record: " & R'Image);
   end;

   A1 : constant Kernel_Id_Bytes := (16#c1#, 16#4d#, 16#42#);
   A2 : constant Kernel_Id_Bytes := (1 => 16#2e#);
begin
   Print_Kernel_Id_Bytes (A1);
   Print_Kernel_Id_Bytes (A2);
end;
