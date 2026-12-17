with Ada.Text_IO; use Ada.Text_IO;
procedure topla with SPARK_Mode is
    subtype Aralik is Integer range 1 .. 15;
    procedure Topla 
        (A : in Aralik;
         B : in Aralik;
         Sonuc : out Integer)
    with Pre => A in 1 .. 15 and then B in 1 .. 15 and then A + B <= 30 and then A + B >= 0,
         Post => Sonuc = A + B
    is
    begin
        Sonuc := A + B;
    end Topla;
    X : Aralik := 4;
    Y : Aralik := 5;
    S : Integer;
begin
    Put_Line("TOPLAMA");
    Topla (A => X, B => Y, Sonuc => S);
    Put("Sonuc: ");
    Put_Line(Integer'Image(S));
end topla;
