function z=Dr(nxx)
global Accuracy Recall Precision MSE ANN output col data strain_ann excel outputNormal

nxx = unique(round(nxx));
nxx(nxx < 1) = 1;
nxx(nxx > col-1) = col-1;
nxx = nxx(1:min(length(nxx), col-1));

if isempty(nxx)
    nxx = 1;
end

x = data(:, nxx)';
y = data(:, col)';
excel = data;

dt_exp = abs(y - 0.001);
strain_exp = dt_exp ./ 0.001;

ANN = ANN_toolbox(x, y);

Accuracy = 0;
Recall = 0;
Precision = 0;
MSE = 1e6;
output = y;
outputNormal = y;
strain_ann = strain_exp;

if ~isempty(ANN.net) && ~any(isnan(ANN.trainTargets(:)))
    try
        output = ANN.net(x);
        outputNormal = output;
        
        dt_ann = abs(output - 0.001);
        strain_ann = dt_ann ./ 0.001;
        
        [Accuracy, Recall, Precision] = ROCchart(y, output);
        MSE = mean(ANN.error.^2);
        
    catch ME
        warning('Error in ANN evaluation: %s', ME.message);
    end
end

Feature = numel(nxx);

z = [-Accuracy; -Recall; -Precision; MSE; Feature; min(strain_ann)];

z(isnan(z)) = 1e6;
z(isinf(z)) = 1e6;

end