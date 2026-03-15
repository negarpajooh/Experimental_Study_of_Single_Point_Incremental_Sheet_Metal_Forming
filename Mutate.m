function y = Mutate(x, mu, sigma, VarMax)
nVar = numel(x);
nMu = max(1, ceil(mu * nVar));

y = x;
j = randsample(nVar, min(nMu, nVar));

for k = 1:length(j)
    mutated_val = x(j(k)) + sigma * randn();
    mutated_val = round(mutated_val);
    mutated_val = max(1, min(VarMax, mutated_val));
    y(j(k)) = mutated_val;
end

y = unique(y);
y(y < 1) = 1;
y(y > VarMax) = VarMax;

if isempty(y)
    y = randi([1, VarMax]);
end
end