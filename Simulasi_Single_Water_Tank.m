
%% SIMULASI SINGLE WATER TANK
clear;
clc;
close all;

%% 1. PARAMETER SISTEM
A = 0.02;          % Luas penampang tangki (m^2)
a = 3e-4;          % Koefisien aliran keluar
Ts = 0.5;          % Sampling time (detik)

N = 2400;          % Jumlah data
t = (0:N-1)'*Ts;   % Waktu simulasi

h0 = 0.10;         % Ketinggian air awal (m)

%% 2. MEMBUAT INPUT DEBIT AIR
rng(10);

blockSamples = 40;
nBlocks = ceil(N/blockSamples);

% Debit air dibuat bervariasi
uLevels = (0.8 + 1.4*rand(nBlocks,1))*1e-4;

u = repelem(uLevels,blockSamples);
u = u(1:N);

%% 3. SIMULASI DINAMIKA TANGKI
h = zeros(N,1);
h(1) = h0;

for k = 1:N-1

    % Debit air keluar
    Qout = a*sqrt(max(h(k),0));

    % Persamaan dinamika tangki
    h(k+1) = h(k) + (Ts/A)*(u(k)-Qout);

    % Mencegah ketinggian air negatif
    h(k+1) = max(h(k+1),0);

end

%% 4. MENAMBAHKAN NOISE PENGUKURAN
noiseStd = 0.0002;
y = h + noiseStd*randn(N,1);

%% 5. MEMBUAT DATA IDDATA
data = iddata(y,u,Ts);

%% 6. MEMBAGI DATA TRAINING DAN VALIDATION
Ntrain = floor(0.7*N);

dataEst = iddata(y(1:Ntrain), ...
                 u(1:Ntrain),Ts);

dataVal = iddata(y(Ntrain+1:end), ...
                 u(Ntrain+1:end),Ts);

%% 7. MENAMPILKAN GRAFIK INPUT DAN OUTPUT
figure;

subplot(2,1,1);
stairs(t,u,'b');
grid on;
xlabel('Waktu (detik)');
ylabel('Debit Air Masuk (m^3/s)');
title('Input Sistem - Debit Air Masuk');

subplot(2,1,2);
plot(t,y,'r');
grid on;
xlabel('Waktu (detik)');
ylabel('Ketinggian Air (m)');
title('Output Sistem - Ketinggian Air');

%% 8. MENAMPILKAN INFORMASI DATA
fprintf('Jumlah seluruh data : %d\n',N);
fprintf('Data training       : %d\n',length(dataEst.y));
fprintf('Data validation     : %d\n',length(dataVal.y));

fprintf('Ketinggian minimum  : %.4f m\n',min(y));
fprintf('Ketinggian maksimum : %.4f m\n',max(y));

%% 9. MENYIMPAN DATA
save('SingleWaterTank_Data.mat', ...
     'data','dataEst','dataVal','u','y','h','t','Ts','A','a');

disp('Simulasi selesai. Dataset berhasil disimpan.');
