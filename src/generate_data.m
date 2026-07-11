function txBits = generate_data(params)
    % Calculate required bits and generate random binary stream
    numBits = log2(params.M) * params.fftSize * params.numTx; 
    txBits = randi([0 1], numBits, 1);
end