function txSignal = modulate_signal(txBits, params)
    % 1. QAM Modulation
    txSymbols = qammod(txBits, params.M, 'InputType', 'bit', 'UnitAveragePower', true);
    
    % 2. MIMO Reshaping
    txSymbolsMIMO = reshape(txSymbols, params.fftSize, params.numTx);
    
    % 3. OFDM Modulation (IFFT)
    txOFDM = ifft(txSymbolsMIMO, params.fftSize);
    
    % 4. Add Cyclic Prefix
    txSignal = [txOFDM(end-params.cpLength+1:end, :); txOFDM];
end