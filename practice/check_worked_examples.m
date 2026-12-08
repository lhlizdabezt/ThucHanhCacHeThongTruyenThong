% Check the numerical results in communication-systems-worked-examples.pdf.
% Runs in MATLAB without additional toolboxes. Simulink is used for the
% model exercises referenced in the PDF.

sampleRate = 60000;
time = (0:sampleRate / 10 - 1) / sampleRate;
message = 2 * cos(2 * pi * 300 * time);
carrier = cos(2 * pi * 6000 * time);
transmitted = (4 + message) .* carrier;
assert(max(abs(transmitted - (4 * carrier + ...
    cos(2 * pi * 5700 * time) + cos(2 * pi * 6300 * time)))) < 1e-10);

mixed = transmitted .* carrier;
mixedSpectrum = fft(mixed);
frequencies = min(0:numel(time)-1, numel(time)-(0:numel(time)-1)) ...
    * sampleRate / numel(time);
mixedSpectrum(frequencies > 450) = 0;
recovered = 2 * (real(ifft(mixedSpectrum)) - 2);
assert(max(abs(recovered - message)) < 1e-10);

pcmWords = ["101001", "001111", "110100"];
serialWord = join(pcmWords, "");
assert(serialWord == "101001001111110100");
receivedWords = extractBetween(repmat(serialWord, size(pcmWords)), ...
    [1, 7, 13], [6, 12, 18]);
assert(all(receivedWords == pcmWords));
assert(6 * 3 * 10000 == 180000);

sampleRate = 240000;
time = (0:119) / sampleRate;
tones = sin(2 * pi * [12000; 18000] .* time);
correlatorOutputs = tones * tones.';
assert(max(abs(correlatorOutputs - 60 * eye(2)), [], "all") < 1e-10);

source = "0100010000";
groupsByOrder = {["00", "01", "10", "11"], ...
    ["000", "001", "010", "100", "011", "101", "110", "111"]};
codesByOrder = {["0", "100", "11", "101"], ...
    ["0", "110", "101", "100", "11110", "11101", "11100", "11111"]};
expectedStreams = ["100010000", "10111000"];
expectedLengths = [1.6875, 2.46875];
for order = 2:3
    groups = groupsByOrder{order - 1};
    codes = codesByOrder{order - 1};
    padding = mod(-strlength(source), order);
    padded = source + string(repmat('0', 1, padding));
    starts = 1:order:strlength(padded);
    words = extractBetween(repmat(padded, size(starts)), starts, starts + order - 1);
    [present, indices] = ismember(words, groups);
    assert(all(present));
    encoded = join(codes(indices), "");
    assert(encoded == expectedStreams(order - 1));
    assert(extractBefore(decodePrefix(encoded, groups, codes), ...
        strlength(source) + 1) == source);

    onesPerGroup = count(groups, "1");
    probabilities = 0.25 .^ onesPerGroup .* 0.75 .^ (order - onesPerGroup);
    assert(abs(sum(probabilities .* strlength(codes)) - ...
        expectedLengths(order - 1)) < 1e-12);
end

disp("AM, PCM-TDM, BFSK, and Huffman checks passed.");

function decoded = decodePrefix(encoded, groups, codes)
    decoded = "";
    remaining = char(encoded);
    while ~isempty(remaining)
        matches = arrayfun(@(code) startsWith(string(remaining), code), codes);
        assert(nnz(matches) == 1, "The remaining stream has no unique prefix.");
        decoded = decoded + groups(matches);
        remaining = remaining(strlength(codes(matches)) + 1:end);
    end
end
