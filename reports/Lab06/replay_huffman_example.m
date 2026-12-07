% Reproduce the report's source-extension comparison from its recorded message.
recorded = [0 1 0 0 0 1 0 0 0 0];
probabilityOne = 0.2;
expectedLength = [1.56 2.184];
expectedEncoded = {[1 0 0 0 1 0 0 0 0], [1 0 1 1 1 0 0 0]};

for order = 2:3
    symbols = 1:2^order;
    alphabet = de2bi(symbols - 1, order, 'left-msb');
    probabilities = prod(probabilityOne.^alphabet .* (1 - probabilityOne).^(1 - alphabet), 2)';
    [dictionary, averageLength] = huffmandict(symbols, probabilities);
    assert(abs(averageLength - expectedLength(order - 1)) < 1e-12);

    encoded = roundTrip(recorded, order, dictionary);
    assert(isequal(encoded, expectedEncoded{order - 1}));
    for value = 0:2^numel(recorded) - 1
        message = de2bi(value, numel(recorded), 'left-msb');
        roundTrip(message, order, dictionary);
    end
    fprintf('Order %d: %s (%d bits), %.3f bits per source block.\n', ...
        order, num2str(encoded), numel(encoded), averageLength);
end
disp('All 2,048 round-trip checks passed.');

function encoded = roundTrip(message, order, dictionary)
    padding = mod(-numel(message), order);
    groups = reshape([message zeros(1, padding)], order, [])';
    labels = bi2de(groups, 'left-msb')' + 1;
    encoded = huffmanenco(labels, dictionary);
    decoded = huffmandeco(encoded, dictionary);
    recovered = reshape(de2bi(decoded - 1, order, 'left-msb')', 1, []);
    assert(isequal(message, recovered(1:numel(message))));
end
