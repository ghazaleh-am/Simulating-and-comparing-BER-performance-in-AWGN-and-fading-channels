% 16-QAM with Hamming Coding
% Comparison of AWGN Channel vs. Rayleigh Fading Channel
%%
clc;
clear;
close all;

%% System Configuration
M = 16;                 
k_sym = log2(M);        

% Hamming Code Parameters
n_code = 7; 
k_code = 4;
code_rate = k_code / n_code; 

N_bits = 1e5;          
N_bits = ceil(N_bits / k_code) * k_code;

Eb_N0_dB = 0:2:24;      

BER_awgn     = zeros(1, length(Eb_N0_dB));
BER_rayleigh = zeros(1, length(Eb_N0_dB));

disp('Starting Simulation: AWGN vs Rayleigh with Hamming(7,4)...');

%% Simulation
for i = 1:length(Eb_N0_dB)
    
    % Transmitter
    data = randi([0 1], N_bits, 1); 
    
    % Channel Coding (Hamming 7,4)
    data_matrix = reshape(data, k_code, []).'; 
    encoded_matrix = encode(data_matrix, n_code, k_code, 'hamming/binary');
    encoded_bits = encoded_matrix.'; 
    encoded_bits = encoded_bits(:); 
    
    % Modulation (16-QAM)
    tx_sym = qammod(encoded_bits, M, 'InputType', 'bit', 'UnitAveragePower', true);
    
    
    % Calculate Noise Power
    Eb_N0_lin = 10^(Eb_N0_dB(i)/10);
    Es_N0_lin = Eb_N0_lin * k_sym * code_rate; 
    N0 = 1 / Es_N0_lin;
    noise_sigma = sqrt(N0 / 2);
    
    % Generate Noise 
    noise = noise_sigma * (randn(size(tx_sym)) + 1j*randn(size(tx_sym)));
    
    % AWGN Channel
   
    rx_sym_awgn = tx_sym + noise;
    
    % Rayleigh Fading Channel
    % Fading Coefficients (h)
    h = (randn(size(tx_sym)) + 1j*randn(size(tx_sym))) / sqrt(2);
    rx_sym_rayleigh = h .* tx_sym + noise;
    
    
    % Receiver
    
    % Equalization
    % AWGN
    rx_eq_awgn = rx_sym_awgn;
    
    % Rayleigh
    rx_eq_rayleigh = rx_sym_rayleigh ./ h;
    
    % Demodulation
    rx_bits_raw_awgn     = qamdemod(rx_eq_awgn, M, 'OutputType', 'bit', 'UnitAveragePower', true);
    rx_bits_raw_rayleigh = qamdemod(rx_eq_rayleigh, M, 'OutputType', 'bit', 'UnitAveragePower', true);
    
    % 3. Channel Decoding (Hamming)
    % Decode AWGN
    rx_mat_awgn = reshape(rx_bits_raw_awgn, n_code, []).';
    dec_mat_awgn = decode(rx_mat_awgn, n_code, k_code, 'hamming/binary');
    rx_bits_final_awgn = dec_mat_awgn.';
    rx_bits_final_awgn = rx_bits_final_awgn(:);
    
    % Decode Rayleigh
    rx_mat_ray = reshape(rx_bits_raw_rayleigh, n_code, []).';
    dec_mat_ray = decode(rx_mat_ray, n_code, k_code, 'hamming/binary');
    rx_bits_final_rayleigh = dec_mat_ray.';
    rx_bits_final_rayleigh = rx_bits_final_rayleigh(:);
    
    
    % Error Counting
    [~, BER_awgn(i)]     = biterr(data, rx_bits_final_awgn);
    [~, BER_rayleigh(i)] = biterr(data, rx_bits_final_rayleigh);
    
    fprintf('Eb/N0 = %2d dB | AWGN BER: %.5f | Rayleigh BER: %.5f\n', ...
        Eb_N0_dB(i), BER_awgn(i), BER_rayleigh(i));
end

%% Plot Results
figure;
semilogy(Eb_N0_dB, BER_awgn, 'b-s', 'LineWidth', 2, 'MarkerSize', 8); hold on;
semilogy(Eb_N0_dB, BER_rayleigh, 'r-o', 'LineWidth', 2, 'MarkerSize', 8);
grid on;
title('Performance Comparison: 16-QAM (Coded) in AWGN vs. Rayleigh');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate (BER)');
legend('AWGN Channel (Ideal)', 'Rayleigh Fading (Mobile)');
axis([0 24 1e-5 1]);