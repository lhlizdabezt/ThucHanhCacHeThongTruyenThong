clear all
n = 10
p = 0.2
x = binornd(1, p, [1 n])
xp = reshape([x(1:2:n-1) x(2:2:n)], n/2, 2)
t = bi2de(xp, 'left-msb')'
sig = t + 1
symbols = [1 2 3 4]
prob = [(1-p)*(1-p) p*(1-p) (1-p)*p p*p]
[dict, L] = huffmandict(symbols, prob)
hcode = huffmanenco(sig, dict)
dhsig = huffmandeco(hcode, dict)
th = dhsig - 1
xph = de2bi(th, 2, 'left-msb')
xh = zeros(1, n)
for i = 1:1:n/2
    xh(2*i-1) = xph(i, 1)
    xh(2*i) = xph(i, 2)
end
ok = isequal(x, xh)
H = -sum(prob .* log2(prob))
eta = H / L * 100
disp(x)
disp(hcode)
disp(xh)
disp(ok)
disp([H L eta])
