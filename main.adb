with Ada.Text_IO; use Ada.Text_IO;
with Fizik;
procedure Main with SPARK_Mode => Off is
    package Int_IO is new Ada.Text_IO.Integer_IO (Integer); use Int_IO;
    User_H : Integer;
    User_G : Integer;
    User_T : Integer;
    User_T_T : Integer;
begin
    Put_Line("FİZİK MOTORU");
    Put_Line("Yukseklik (H) bulma.");
    Put("Yer Cekimi (G) giriniz, ");
    Get(User_G);
    Put("Zaman (T) giriniz, ");
    Get(User_T);
    User_T_T := User_T * User_T ;
    if User_G in Fizik.Aralik and then User_T in Fizik.Aralik and then User_T_T in Fizik.Aralik then
        Fizik.Yukseklik(H => User_H, G => User_G, T => User_T, T_T => User_T_T);
        Put("Sonuc: ");
        Put_Line(Integer'Image(User_H));
    else
        Put_Line("Gecersiz islem.");
    end if;
end Main;
