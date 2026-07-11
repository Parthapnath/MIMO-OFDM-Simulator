%% Setup Paths
% Tell MATLAB to look inside our folders for the functions
addpath('config');
addpath('src');

%% 1. Initialize System
params = sim_parameters();
berResults = zeros(1, length(params.snrRange)); 

%% 2. Main Simulation Loop
for i = 1:length(params.snrRange)
    currentSNR = params.snrRange(i);
    totalErrors = 0;
    totalBits = 0;
    
    for f = 1:params.numFrames
        % The Pipeline
        txBits = generate_data(params);
        txSignal = modulate_signal(txBits, params);
        
        % We need to pass H (the channel matrix) to the receiver so it can equalize
        [rxSignal, H] = apply_channel(txSignal, currentSNR, params); 
        
        rxBits = receiver_chain(rxSignal, H, params);
        
        % Calculate errors
        [errs, ~] = biterr(txBits, rxBits);
        totalErrors = totalErrors + errs;
        totalBits = totalBits + length(txBits);
    end
    
    berResults(i) = totalErrors / totalBits; 
end

%% 3. Plot and Save Results
figure('Name', 'BER Performance', 'NumberTitle', 'off');
semilogy(params.snrRange, berResults, 'b-o', 'LineWidth', 2, 'MarkerSize', 8);

title('BER vs. SNR for 2x2 MIMO-OFDM (16-QAM)');
xlabel('Signal-to-Noise Ratio (SNR) in dB');
ylabel('Bit Error Rate (BER)');
grid on;
axis([0 30 10^-5 1]); 

% Create results directory if it doesn't exist and save the plot
if ~exist('results', 'dir')
    mkdir('results');
end
saveas(gcf, 'results/waterfall_curve.png');
disp('Simulation complete. Graph saved to results/waterfall_curve.png');