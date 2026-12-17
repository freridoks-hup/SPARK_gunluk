with Ada.Text_IO; use Ada.Text_IO;

procedure carp with SPARK_Mode is
    subtype Sinirlar is Integer range 10 .. 20;
    procedure Hesaplama
        (A : in Sinirlar;
         B : in Sinirlar;
         Sonuc : out Integer)
        with Pre => A * B >= 100 and then A * B <= 400,
             Post => Sonuc = A * B
    is
    begin
        Sonuc := A * B;
    end Hesaplama;
    X : Sinirlar := 12;
    Y : Sinirlar := 15;
    S : Integer;
begin
    Put_Line("--CARP--");
    Hesaplama (A => X, B => Y, Sonuc => S);
    Put("Carpimleri: ");
    Put_Line(Integer'Image(S));
end carp;
