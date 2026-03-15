function [y1, y2] = Crossover(x1, x2, VarMax)
combined = unique([x1, x2]);
nCombined = length(combined);

if nCombined < 2
    y1 = x1;
    y2 = x2;
    return;
end

nSplit = randi([1, nCombined-1]);
idx = randperm(nCombined);

y1 = combined(idx(1:nSplit));
y2 = combined(idx(nSplit+1:end));

if isempty(y1)
    y1 = randi([1, VarMax]);
end
if isempty(y2)
    y2 = randi([1, VarMax]);
end
end