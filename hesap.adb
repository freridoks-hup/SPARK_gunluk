pragma SPARK_Mode (On);

package body Hesap is
    procedure Carp
        (A : in Aralik;
         B : in Aralik;
         C : out Integer)
    is
    begin
        C := A * B;
    end Carp;
    procedure Topla
        (A : in Aralik;
         B : in Aralik;
         C : out Integer)
    is
    begin
        C := A + B;
    end Topla;
    procedure Cikar
        (A : in Aralik;
         B : in Aralik;
         C : out Integer)
    is
    begin
        C := A - B;
    end Cikar;
    procedure Bol
        (A : in Aralik_F;
         B : in Aralik_F;
         C : out Float)
    is
    begin
        C := A / B;
    end Bol;
end Hesap;
