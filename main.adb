with Ada.Text_IO; use Ada.Text_IO;
with Tren;
procedure Main with SPARK_Mode => Off is
    package Int_IO is new Ada.Text_IO.Integer_IO (Integer); use Int_IO;
    Usr_Tren_Paydasi : Integer;
    Usr_Yavaslama : Integer;
    Usr_Hiz : Integer;
    Usr_Hiz_Karesi : Integer;
    Usr_Mesafe : Integer;
begin
    Put_Line("TREN SİSTEMİ MEKANİZMASİ");
    Put("Hiz Kac?");
    Get(Usr_Hiz);
    Put("Yavaslamamiz kac?");
    Get(Usr_Yavaslama);
    Usr_Hiz_Karesi := Usr_Hiz * Usr_Hiz;
    Usr_Tren_Paydasi := 2 * Usr_Yavaslama;
    if Usr_Hiz in Tren.Aralik and then Usr_Yavaslama in Tren.Aralik and then Usr_Hiz_Karesi in Tren.Aralik and then Usr_Tren_Paydasi in Tren.Aralik then
        Tren.Tren_Fren(Tren_Paydasi => Usr_Tren_Paydasi, Yavaslama => Usr_Yavaslama, Hiz => Usr_Hiz, Hiz_Karesi => Usr_Hiz_Karesi, Mesafe => Usr_Mesafe);
        Put("Mesafe: ");
        Put_Line(Integer'Image(Usr_Mesafe));
    else
        Put_Line("Gecersiz İslem..");
    end if;
end Main;
