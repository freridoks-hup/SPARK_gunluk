pragma SPARK_Mode (On);
package Hesap is
    subtype Aralik is Integer range 1 .. 200;
    subtype Aralik_F is Float range 0.0 .. 200.0;
    procedure Carp
        (A : in Aralik;
         B : in Aralik;
         C : out Integer)
    with Pre => A * B >= 1 and then A * B <= 40000,
         Post => C = A * B;
    procedure Topla
        (A : in Aralik;
         B : in Aralik;
         C : out Integer)
    with Pre => A + B >= 2 and then A + B <= 400,
         Post => C = A + B;
    procedure Cikar
        (A : in Aralik;
         B : in Aralik;
         C : out Integer)
    with Pre => A - B >= -199 and then A + B <= 199,
         Post => C = A - B;
    procedure Bol
        (A : in Aralik_F;
         B : in Aralik_F;
         C : out Float)
    with Pre => B >= 1.0;
end Hesap;
