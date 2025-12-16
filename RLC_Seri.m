function V = RLC_Seri(R,L,C,Vs)
%Fungsi baru yang menerima vektor R sebagai argumen
%Menentukan warna dan gaya garis untuk setiap grafik
colors = ['r','b','g'];
styles = ['-','--',':'];

%Menentukan legenda untuk setiap grafik
legends = {'Underdamped','Criticallydamped','Overdamped'};
%Menyimpan grafik pertama dan memungkinkan penambahan grafik baru
hold on
%Melakukan perulangan untuk setiap elemen vektor R
for i = 1:length(R)
    %Memanggil fungsi RungKuttRLC dengan nilai R yang sesuai
    V = RungKuttRLC(R(i),L,C,Vs);
    %Mengubah warna dan gaya garis sesuai dengan indeks i
    set (gca, 'ColorOrderIndex', i);
    set (gca, 'LineStyleOrderIndex', i);
   
    %Menampilkan grafik dengan warna dan gaya garis yang berbeda
    plot (V(:,2),V(:,3),colors(i),styles(i),"LineWidth",1);
end
%Memberikan legenda untuk setiap grafik
legend (legends);
%Menampilkan semua grafik yang ada
hold on
end


