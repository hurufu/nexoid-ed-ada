with Nexoid.Common;

package Nexoid.Alt is
   use Nexoid.Common;

   type Kernel_Id_Enum is (
      C1,       -- Visa Asia/Pacific (?)
      C2,       -- PayPass (MasterCard, maestro, ...)
      C3,       -- payWave (Visa, Visa electron, V-PAY, ...)
      C4,       -- Expresspay (American Express)
      C5,       -- JCB
      C6,       -- Discover
      C7,       -- Union Pay (CUP, UnionPay International)
      IK,       -- Interac (Canada)
      EK,       -- EPAL (Australia)
      RK,       -- RuPay (India)
      GK,       -- Gemalto PURE
      PB,       -- PagoBANCOMAT (Italy)
      WK,       -- Reserved for WISE
      BK,       -- Reserved for CPACE
      GiroCard, -- Girocard Scheme (represented by Euro Kartensysteme GmbH) <sabine.sieberling@eurokartensysteme.de>
      TROY,     -- TROY <sozen@bkm.com.tr>
      RuPay,    -- National Payment Corporation of India <rupay@npci.org.in>
      SAMA,     -- Saudi Arabian Monetary Authority <aalrasheed@sama.gov.sa>
      CPACE,    -- European Card Payment Cooperation AV <carmencarnero@sistemapay.es>
      TRANS,    -- Trans Commerce, Inc. <davedenney@comcast.net>
      PURE,     -- PURE (by Thales DIS) <pure-contact@thalesgroup.com>
      WLA,      -- White Label Alliance (by IDEMIA) <mario.oura@idemia.com>
      E,        -- EMV Contact kernel
      M,        -- Magnetic stripe and manual entry kernel
      SK,       -- SIBS (Portugal) Deprecated in favor of SB
      DOM,      -- Domestic kernel
      SB        -- SIBS MB (MULTIBANCO, Portugal)
   );
   for Kernel_Id_Enum use (
      -- 16#00# Always an invalid value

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

      SB       => 16#C14D42#
   );

   subtype Nexo_Kernel_Id_Type is Kernel_Id_Enum
      with dynamic_predicate =>
            Nexo_Kernel_Id_Type in C1 .. C7 | E | M | GiroCard | CPACE | PURE;
   -- Kernel Id's specified by Nexo

   type Kernel_Id_Kind is (
      EMV_International,
      EMV_Domestic,
      Non_EMV_Domestic
   );
   for Kernel_Id_Kind use (
      EMV_International => 2#00#,
      EMV_Domestic      => 2#10#,
      Non_EMV_Domestic  => 2#11#
   );

   type Short_Kernel_Id_Type is range 0 .. 2#11_1111#;

   type Kernel_Id_Short is
      record
         Kind            : Kernel_Id_Kind;
         Short_Kernel_Id : Short_Kernel_Id_Type;
      end record;
   for Kernel_Id_Short use
      record
         Short_Kernel_Id at 0 range 0 .. 5;
         Kind            at 0 range 6 .. 7;
      end record;

   type Extended_Kernel_Id_Type is array (1 .. 2) of Byte;

   type Max_Kernel_Id_Type is null record;
   -- TODO: Specify format

   type Kernel_Id_Record_Variant is (Short, Extended, Max);
   type Extended_Or_Max_Type (Variant : Kernel_Id_Record_Variant) is
      record
         Extended_Kernel_Id : Extended_Kernel_Id_Type;
         case Variant is
            when Short =>
               null;
            when Extended =>
               null;
            when Max =>
               Max : Max_Kernel_Id_Type;
         end case;
      end record
         with unchecked_union;

   type Kernel_Id_Record (Variant : Kernel_Id_Record_Variant) is
      record
         Kind            : Kernel_Id_Kind;
         Short_Kernel_Id : Short_Kernel_Id_Type;
         case Variant is
            when Short =>
               null;
            when Extended | Max =>
               Rest : Extended_Or_Max_Type (Variant);
         end case;
      end record
         with unchecked_union;

   type Kernel_Id_Length is range 1 .. 8;
   type Kernel_Id_Bytes is array (Kernel_Id_Length range <>) of Byte;

   type Kernel_Id_View is (Enum, Arr, Rec);
   type Kernel_Id_Type (View : Kernel_Id_View := Kernel_Id_View'First) is
      record
         case View is
            when Enum =>
               Enum  : Kernel_Id_Enum;
            when Arr =>
               Arr   : Kernel_Id_Bytes (1 .. 1);
            when Rec =>
               Rec   : Kernel_Id_Record (Short);
         end case;
      end record
         with
            unchecked_union,
            dynamic_predicate =>
               (case Kernel_Id_Type.Enum is
                  when C1 .. DOM => Arr'Length = 1,
                  when SB => Arr'Length = 3);


end;
