with Ada.Text_IO, Nexoid.Common;
use Ada.Text_IO, Nexoid.Common;

procedure Test is

   type ASRPD_Byte is new Byte;
   type ASRPD_Identifier is array (1 .. 2) of ASRPD_Byte;
   type ASRPD_Bytes_Index is range 0 .. 1000;
   type ASRPD_Index is range 0 .. 255;

   type ASRPD_Proprietary_Content is array (ASRPD_Index range <>) of ASRPD_Byte;
   type ASRPD_Bytes is array (ASRPD_Bytes_Index range <>) of ASRPD_Byte;

   function ASRPD_Search (Buf : ASRPD_Bytes; Id : ASRPD_Identifier) return ASRPD_Proprietary_Content is
      Empty : constant ASRPD_Proprietary_Content (ASRPD_Index'Last .. ASRPD_Index'First) := (others => 0);
      I     : ASRPD_Bytes_Index := ASRPD_Bytes_Index'First;
   begin
      while I + 3 < Buf'Length loop
         declare
            Cur_Id_First  : constant ASRPD_Bytes_Index := I;
            Cur_Id_Last   : constant ASRPD_Bytes_Index := I + 1;
            Cur_Id_Buf    : constant ASRPD_Bytes       := Buf (Cur_Id_First .. Cur_Id_Last);
            Cur_Id        : constant ASRPD_Identifier  := ASRPD_Identifier (Cur_Id_Buf);

            Length_Index  : constant ASRPD_Bytes_Index := I + 2;
            Length_Byte   : constant ASRPD_Byte        := Buf (Length_Index);
            Length        : constant ASRPD_Bytes_Index := ASRPD_Bytes_Index (Length_Byte);

            Content_First : constant ASRPD_Bytes_Index := I + 3;
            Content_Last  : ASRPD_Bytes_Index;
         begin
            if I > ASRPD_Bytes_Index'Last - Length then
               exit;
            end if;
            Content_Last := I + Length;
            I := Content_Last + 1;
            if Cur_Id = Id then
               declare
                  Content_Bytes : constant ASRPD_Bytes := Buf (Content_First .. Content_Last);
               begin
                  return ASRPD_Proprietary_Content (Content_Bytes);
               end;
            end if;
         end;
      end loop;
      return Empty;
   end;

   Card_Data_ASRPD : constant ASRPD_Bytes (ASRPD_Bytes_Index'First .. ASRPD_Bytes_Index'First + 2) := (others => 0);
   Prod_Id         : constant ASRPD_Proprietary_Content := ASRPD_Search (Card_Data_ASRPD, (0, 0));

begin
   Put_Line ("Dupa");
   -- Put_Line (Card_Data_ASRPD'Image);
   -- Put_Line (Prod_Id'Image);
   Put_Line ("Blada");
end;
