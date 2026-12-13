
%% PENGUJIAN VARIASI LUAS PENAMPANG TANGKI
clear; clc; close all;

% Memuat model NLARX lama
load('Model_NLARX.mat','model_NLARX');

% Daftar dataset variasi parameter
fileData = {
    'Data_Variasi_A_018.mat'
    'Data_Variasi_A_022.mat'
};

nilaiA = [0.018; 0.022];

hasil = zeros(2,2);

for i = 1:2

    % Memuat dataset
    S = load(fileData{i},'dataVal');

    % Menguji model NLARX tanpa training ulang
    [yhat,fit] = compare(S.dataVal,model_NLARX);

    % Menghitung RMSE
    yAktual = S.dataVal.OutputData;
    yPrediksi = yhat.OutputData;

    rmse = sqrt(mean((yAktual-yPrediksi).^2));

    hasil(i,:) = [fit rmse];

end

% Menampilkan hasil
TabelVariasiA = table(nilaiA,hasil(:,1),hasil(:,2), ...
    'VariableNames',{'LuasPenampang_A','ModelFit','RMSE'});

disp(TabelVariasiA);
