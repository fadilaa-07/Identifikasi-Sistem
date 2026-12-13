
%% PENGUJIAN PENGARUH NOISE
clear;
clc;
close all;

%% 1. LOAD PARAMETER DAN DATA AWAL
load('SingleWaterTank_Data.mat');

%% 2. MENYIAPKAN TINGKAT NOISE
noiseLevel = [0.0001 0.0002 0.0005];

hasilNoise = zeros(3,2);

%% 3. LOAD MODEL NLARX LAMA
load('Model_NLARX.mat','model_NLARX');

%% 4. PENGUJIAN SETIAP TINGKAT NOISE
for i = 1:length(noiseLevel)

    % Membuat output dengan noise berbeda
    rng(100+i);
    N = length(h);
    yNoise = h + noiseLevel(i)*randn(N,1);

    % Membuat dataset identifikasi baru
    dataNoise = iddata(yNoise,u,Ts);

    % Menguji model lama tanpa estimasi ulang
    [yhat,fitNoise] = compare(dataNoise,model_NLARX);

    % Menghitung RMSE
    yPrediksi = yhat.OutputData;

    rmseNoise = sqrt(mean( ...
        (yNoise-yPrediksi).^2));

    hasilNoise(i,:) = [fitNoise rmseNoise];

end

%% 5. MENAMPILKAN HASIL
TabelNoise = table(noiseLevel', ...
    hasilNoise(:,1),hasilNoise(:,2), ...
    'VariableNames', ...
    {'NoiseStd','ModelFit','RMSE'});

disp(TabelNoise);

% Grafik sensitivitas noise
figure;

subplot(1,2,1);
plot(noiseLevel, hasilNoise(:,1), '-o', ...
    'LineWidth', 1.5, 'MarkerSize', 7);
xlabel('Noise Std');
ylabel('Model Fit (%)');
title('Pengaruh Noise terhadap Model Fit');
grid on;

subplot(1,2,2);
plot(noiseLevel, hasilNoise(:,2), '-o', ...
    'LineWidth', 1.5, 'MarkerSize', 7);
xlabel('Noise Std');
ylabel('RMSE (m)');
title('Pengaruh Noise terhadap RMSE');
grid on;
