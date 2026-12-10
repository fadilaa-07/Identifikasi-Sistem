
%% IDENTIFIKASI SISTEM LINIER MENGGUNAKAN ARX
clear;
clc;
close all;

%% 1. LOAD DATA
load('SingleWaterTank_Data.mat');

%% 2. MENENTUKAN ORDE MODEL ARX
% [na nb nk]
% na = orde output
% nb = orde input
% nk = input delay

orders = [4 3 1];

%% 3. ESTIMASI MODEL ARX
model_ARX = arx(dataEst,orders);

%% 4. MENAMPILKAN MODEL
disp('Model ARX yang diperoleh:');
present(model_ARX);


%% 5. VALIDASI MODEL DAN VISUALISASI

[yhat,fit] = compare(dataVal,model_ARX);

% Data aktual dan hasil prediksi
y_actual = dataVal.y;
y_predicted = yhat.y;

% Waktu validasi
tVal = (0:length(y_actual)-1)'*Ts;

% Membuat grafik
figure;

plot(tVal,y_actual,'b','LineWidth',1.2);
hold on;

plot(tVal,y_predicted,'r--','LineWidth',1.2);

grid on;
xlabel('Waktu (detik)');
ylabel('Ketinggian Air (m)');

title('Perbandingan Output Aktual dan Prediksi ARX');

legend('Output Aktual','Prediksi ARX',...
       'Location','best');

hold off;

%% 6. MENGHITUNG ERROR

RMSE_ARX = sqrt(mean((y_actual-y_predicted).^2));

fprintf('\nHASIL IDENTIFIKASI LINIER ARX\n');
fprintf('Model Fit : %.2f %%\n',fit);
fprintf('RMSE      : %.6f m\n',RMSE_ARX);
