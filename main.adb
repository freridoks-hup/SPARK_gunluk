with Ada.Text_IO; use Ada.Text_IO;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Hesap;
procedure Main with SPARK_Mode => Off is
    One : Integer;
    Two : Integer;
    Output : Integer;
    Secim : Character;
    One_F : Float;
    Two_F : Float;
    Output_F : Float;
begin
    Put_Line("Hesap APP");
    Put("Toplama(T) / Carpma(C) / Cikar(I) / Bol(B)");
    Get(Secim);
    if Secim = 'C' then
        Put("1. sayiyi giriniz, ");
        Get(One);
        Put("2. sayiyi giriniz, ");
        Get(Two);
        if One in Hesap.Aralik and then Two in Hesap.Aralik then
            Hesap.Carp(A => One, B => Two, C => Output);
            Put("Sonuc: ");
            Put_Line(Integer'Image(Output));
        else 
            Put_Line("Gecersiz islem..");
        end if;
    elsif Secim = 'T' then
        Put("1. sayiyi giriniz, ");
        Get(One);
        Put("2. sayiyi giriniz, ");
        Get(Two);
        if One in Hesap.Aralik and then Two in Hesap.Aralik then
            Hesap.Topla(A => One, B => Two, C => Output);
            Put("Sonuc: ");
            Put_Line(Integer'Image(Output));
        else 
            Put_Line("Gecersiz islem..");
        end if;
    elsif Secim = 'I' then
        Put("1. sayiyi giriniz, ");
        Get(One);
        Put("2. sayiyi giriniz, ");
        Get(Two);
        if One in Hesap.Aralik and then Two in Hesap.Aralik then
            Hesap.Cikar(A => One, B => Two, C => Output);
            Put("Sonuc: ");
            Put_Line(Integer'Image(Output));
        else 
            Put_Line("Gecersiz islem..");
        end if;
    elsif Secim = 'B' then
        Put("1. sayiyi giriniz, ");
        Get(One_F);
        Put("2. sayiyi giriniz, ");
        Get(Two_F);
        if One_F in Hesap.Aralik_F and then Two_F in Hesap.Aralik_F then
            Hesap.Bol(A => One_F, B => Two_F, C => Output_F);
            Put("Sonuc: ");
            Put_Line(Float'Image(Output_F));
        else 
            Put_Line("Gecersiz islem..");
        end if;
    else
        Put_Line("Tanımsız sayi..");
    end if;
end Main;
