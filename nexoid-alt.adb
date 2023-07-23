package body Nexoid.Alt is

   type Currency_Numeric is new Currency;
   for Currency_Numeric use (
      CZK => 203,
      DKK => 208,
      HUF => 348,
      ISK => 352,
      NOK => 578,
      SEK => 752,
      CHF => 756,
      GBP => 826,
      RON => 946,
      BGN => 975,
      EUR => 978,
      PLN => 985
   );

   type Kernel_Id_Enum_Packed is new Kernel_Id_Enum;
   for Kernel_Id_Enum_Packed use (
      Default  => 16#00#,

      -- 16#01# .. 16#0F# Reserved for EMV L2 kernel
      C1       => 16#01#,
      C2       => 16#02#,
      C3       => 16#03#,
      C4       => 16#04#,
      C5       => 16#05#,
      C6       => 16#06#,
      C7       => 16#07#,

      -- 16#10# .. 16#1F# Reserved for international non EMVCo kernels
      IK       => 16#10#,
      EK       => 16#11#,
      RK       => 16#12#,
      GK       => 16#13#,
      PB       => 16#14#,
      WK       => 16#16#,
      BK       => 16#17#,

      -- 16#2a# .. 16#31# Registered in public EMVCo database
      GiroCard => 16#2a#,
      TROY     => 16#2b#,
      RuPay    => 16#2c#,
      SAMA     => 16#2d#,
      CPACE    => 16#2e#,
      TRANS    => 16#2f#,
      PURE     => 16#30#,
      WLA      => 16#31#,

      E        => 16#3e#,
      M        => 16#3f#,

      SK       => 16#c1#,

      -- 16#f0# .. 16#ff# Reserved for domestic application kernels
      DOM      => 16#f0#,

      SB       => 16#424DC1# -- Reversed due to endianness
   );

   type Kernel_Id_Record_Packed is new Kernel_Id_Record;
   for Kernel_Id_Record_Packed use
      record
         Domestic        at 0 range 7 .. 7;
         Proprietary     at 0 range 6 .. 6;
         Short_Kernel_Id at 0 range 0 .. 5;
      end record;

   type Kernel_Id_Union_Variant is (Enum, Rec, Arr);
   type Kernel_Id_Union (Variant : Kernel_Id_Union_Variant) is
      record
         case Variant is
            when Enum =>
               Enum : Kernel_Id_Enum_Packed;
            when Rec =>
               Rec : Kernel_Id_Record_Packed (Extended, True, True);
            when Arr =>
               Arr : Kernel_Id_Bytes (1 .. 3);
         end case;
      end record
         with unchecked_union;

   function Convert (E : Kernel_Id_Enum) return Kernel_Id_Record is
      T : constant Kernel_Id_Union := (
         Variant => Enum, Enum => Kernel_Id_Enum_Packed (E));
   begin
      return Kernel_Id_Record (T.Rec);
   end;

   function Convert (E : Kernel_Id_Enum) return Kernel_Id_Bytes is
      T : constant Kernel_Id_Union := (
         Variant => Enum, Enum => Kernel_Id_Enum_Packed (E));
   begin
      return T.Arr;
   end;

   function Convert (R : Kernel_Id_Record) return Kernel_Id_Enum is
      T : constant Kernel_Id_Union := (
         Variant => Rec, Rec => Kernel_Id_Record_Packed (R));
   begin
      return Kernel_Id_Enum (T.Enum);
   end;

end;
