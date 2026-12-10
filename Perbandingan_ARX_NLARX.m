
%% PERBANDINGAN MODEL ARX DAN NLARX
clear;
clc;
close all;

%% 1. LOAD DATA DAN MODEL
load('SingleWaterTank_Data.mat');
load('Model_ARX.mat');
load('Model_NLARX.mat');

%% 2. PREDIKSI DATA VALIDATION
[y_ARX,fit_ARX] = compare(dataVal,model_ARX);
[y_NLARX,fit_NLARX] = compare(dataVal,model_NLARX);

%% 3. DATA AKTUAL DAN PREDIKSI
y_actual = dataVal.y;
pred_ARX = y_ARX.y;
pred_NLARX = y_NLARX.y;

tVal = (0:length(y_actual)-1)'*Ts;

%% 4. GRAFIK PERBANDINGAN
figure;

plot(tVal,y_actual,'k','LineWidth',1.5);
hold on;
plot(tVal,pred_ARX,'b--','LineWidth',1.2);
plot(tVal,pred_NLARX,'r-.','LineWidth',1.2);

grid on;
xlabel('Waktu (detik)');
ylabel('Ketinggian Air (m)');

title('Perbandingan Identifikasi ARX dan NLARX');

legend('Output Aktual','Prediksi ARX',...
       'Prediksi NLARX','Location','best');

%% 5. MENGHITUNG RMSE
RMSE_ARX = sqrt(mean((y_actual-pred_ARX).^2));
RMSE_NLARX = sqrt(mean((y_actual-pred_NLARX).^2));

%% 6. TABEL PERBANDINGAN
Metode = {'ARX';'NLARX'};
Fit = [fit_ARX;fit_NLARX];
RMSE = [RMSE_ARX;RMSE_NLARX];

Hasil = table(Metode,Fit,RMSE);
disp(Hasil);

%% 7. SIMPAN HASIL
save('Hasil_Perbandingan.mat','Hasil');

