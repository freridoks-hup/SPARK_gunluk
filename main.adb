with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Hesap;
procedure Main with SPARK_Mode => Off is
    A : Integer;
    B : Integer;
    S : Integer;
begin
    Put_Line("Sayilari Giriniz.");
    Put("1.Sayi, (max 100)");
    Get(A);
    Put("2.Sayi, (max 100)");
    Get(B);
    if A in Hesap.Sinir and then B in Hesap.Sinir then
        Hesap.Topla (Sayi_Bir => A, Sayi_Iki => B, Sonuc => S);
        Put("Sonuc: ");
        Put_Line(Integer'Image(S));
    else
        Put_Line("Gecersiz sayilar!");
    end if;
end Main;
