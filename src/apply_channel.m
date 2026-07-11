function [rxSignal, H] = apply_channel(txSignal, currentSNR, params)
    % Create random Rayleigh fading channel matrix
    H = (randn(params.numRx, params.numTx) + 1i*randn(params.numRx, params.numTx)) / sqrt(2);
    
    % Apply fading
    rxSignalFaded = txSignal * H.';
    
    % Add Additive White Gaussian Noise (AWGN)
    rxSignal = awgn(rxSignalFaded, currentSNR, 'measured');
end
