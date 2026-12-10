
%% IDENTIFIKASI SISTEM NONLINEAR NLARX
clear;
clc;
close all;

%% 1. LOAD DATA
load('SingleWaterTank_Data.mat');

%% 2. MENENTUKAN ORDE MODEL
% Menggunakan orde kandidat terbaik ARX
orders = [4 3 1];

%% 3. MEMBUAT MODEL NLARX
% Menggunakan nonlinearitas sigmoid network
nonlin = 'sigmoidnet';

model_NLARX = nlarx(dataEst,orders,nonlin);

%% 4. MENAMPILKAN MODEL
disp('Model NLARX yang diperoleh:');
present(model_NLARX);

%% 5. VALIDASI MODEL DAN VISUALISASI

[yhat_NLARX,fit_NLARX] = compare(dataVal,model_NLARX);

% Data aktual dan prediksi
y_actual = dataVal.y;
y_predicted = yhat_NLARX.y;

% Waktu validasi
tVal = (0:length(y_actual)-1)'*Ts;

% Membuat grafik perbandingan
figure;

plot(tVal,y_actual,'b','LineWidth',1.2);
hold on;

plot(tVal,y_predicted,'r--','LineWidth',1.2);

grid on;
xlabel('Waktu (detik)');
ylabel('Ketinggian Air (m)');

title('Perbandingan Output Aktual dan Prediksi NLARX');

legend('Output Aktual','Prediksi NLARX',...
       'Location','best');

hold off;

%% 6. MENGHITUNG RMSE

RMSE_NLARX = sqrt(mean((y_actual-y_predicted).^2));

fprintf('\nHASIL IDENTIFIKASI NONLINEAR NLARX\n');
fprintf('Model Fit : %.2f %%\n',fit_NLARX);
fprintf('RMSE      : %.6f m\n',RMSE_NLARX);
