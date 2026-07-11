function rxBits = receiver_chain(rxSignal, H, params)
    % 1. Remove Cyclic Prefix
    rxOFDM = rxSignal(params.cpLength+1:end, :);
    
    % 2. Reverse OFDM (FFT)
    rxSymbolsMIMO_noisy = fft(rxOFDM, params.fftSize);
    
    % 3. Channel Equalization (Invert the fading matrix)
    W = pinv(H.'); 
    rxSymbolsMIMO_eq = rxSymbolsMIMO_noisy * W;
    
    % 4. Reshape back to single stream
    rxSymbols = reshape(rxSymbolsMIMO_eq, [], 1);
    
    % 5. QAM Demodulation
    rxBits = qamdemod(rxSymbols, params.M, 'OutputType', 'bit', 'UnitAveragePower', true);
end