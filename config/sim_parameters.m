function params = sim_parameters()
    % Define all simulation rules here
    params.M = 16;                 % 16-QAM
    params.numTx = 2;              % 2 Transmit antennas
    params.numRx = 2;              % 2 Receive antennas
    params.fftSize = 64;           % OFDM subcarriers
    params.cpLength = 16;          % Cyclic prefix length
    params.snrRange = 0:5:30;      % SNR range to test
    params.numFrames = 500;        % Packets per SNR for averaging
end