clear all
n = 15
p = 0.2
x = binornd(1, p, [1 n])
r = mod(3 - mod(n, 3), 3)
xpad = [x zeros(1, r)]
N = length(xpad)
xp = reshape([xpad(1:3:N-2) xpad(2:3:N-1) ...
    xpad(3:3:N)], N/3, 3)
t = bi2de(xp, 'left-msb')'
sig = t + 1
symbols = [1 2 3 5 4 6 7 8]
prob = [(1-p)^3 (1-p)^2*p (1-p)*p*(1-p) ...
    p*(1-p)^2 (1-p)*p^2 p*(1-p)*p ...
    p^2*(1-p) p^3]
[dict, L] = huffmandict(symbols, prob)
hcode = huffmanenco(sig, dict)
dhsig = huffmandeco(hcode, dict)
th = dhsig - 1
xph = de2bi(th, 3, 'left-msb')
xhpad = zeros(1, N)
for i = 1:1:N/3
    xhpad(3*i-2) = xph(i, 1)
    xhpad(3*i-1) = xph(i, 2)
    xhpad(3*i) = xph(i, 3)
end
xh = xhpad(1:n)
ok = isequal(x, xh)
H = -sum(prob .* log2(prob))
eta = H / L * 100
disp(x)
disp(xpad)
disp(hcode)
disp(xh)
disp(ok)
disp([H L eta])
