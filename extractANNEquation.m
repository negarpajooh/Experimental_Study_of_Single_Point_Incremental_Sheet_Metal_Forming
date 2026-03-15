function equation = extractANNEquation(net, selectedFeatures)
equation = struct();

IW = net.IW{1};
b1 = net.b{1};
LW = net.LW{2,1};
b2 = net.b{2};

[numHidden, numInputs] = size(IW);

try
    inputMin = net.inputs{1}.processSettings{2}.xmin;
    inputMax = net.inputs{1}.processSettings{2}.xmax;
    outputMin = net.outputs{1}.processSettings{2}.xmin;
    outputMax = net.outputs{1}.processSettings{2}.xmax;
catch
    try
        inputMin = net.inputs{1}.processSettings{1}.xmin;
        inputMax = net.inputs{1}.processSettings{1}.xmax;
        outputMin = net.outputs{1}.processSettings{1}.xmin;
        outputMax = net.outputs{1}.processSettings{1}.xmax;
    catch
        warning('Could not extract preprocessing parameters. Using defaults.');
        inputMin = zeros(numInputs, 1);
        inputMax = ones(numInputs, 1);
        outputMin = 0;
        outputMax = 1;
    end
end

fprintf('\n--- ANN MATHEMATICAL MODEL ---\n');
fprintf('Architecture: %d inputs -> %d hidden neurons -> 1 output\n', numInputs, numHidden);
fprintf('Activation: tansig (hidden), purelin (output)\n');
fprintf('Selected Features: %s\n\n', mat2str(selectedFeatures));

fprintf('Step 1: Input Normalization\n');
for i = 1:numInputs
    if inputMax(i) ~= inputMin(i)
        fprintf('  x%d_norm = 2*(Feature_%d - %.6f)/(%.6f - %.6f) - 1\n', ...
            i, selectedFeatures(i), inputMin(i), inputMax(i), inputMin(i));
    else
        fprintf('  x%d_norm = Feature_%d (constant feature)\n', i, selectedFeatures(i));
    end
end

fprintf('\nStep 2: Hidden Layer (tansig activation)\n');
for j = 1:min(numHidden, 5)
    weight_str = '';
    for i = 1:numInputs
        if i == 1
            weight_str = sprintf('%.4f*x%d', IW(j,i), i);
        else
            if IW(j,i) >= 0
                weight_str = sprintf('%s + %.4f*x%d', weight_str, IW(j,i), i);
            else
                weight_str = sprintf('%s - %.4f*x%d', weight_str, abs(IW(j,i)), i);
            end
        end
    end
    fprintf('  h%d = tansig(%s + %.4f)\n', j, weight_str, b1(j));
end
if numHidden > 5
    fprintf('  ... (%d more hidden neurons)\n', numHidden - 5);
end

fprintf('\nStep 3: Output Layer (linear)\n');
weight_str = '';
for j = 1:min(numHidden, 10)
    if j == 1
        weight_str = sprintf('%.4f*h%d', LW(j), j);
    else
        if LW(j) >= 0
            weight_str = sprintf('%s + %.4f*h%d', weight_str, LW(j), j);
        else
            weight_str = sprintf('%s - %.4f*h%d', weight_str, abs(LW(j)), j);
        end
    end
end
if numHidden > 10
    weight_str = sprintf('%s + ... (%d more terms)', weight_str, numHidden - 10);
end
fprintf('  y_norm = %s + %.4f\n', weight_str, b2);

fprintf('\nStep 4: Output Denormalization\n');
if outputMax ~= outputMin
    fprintf('  Thickness = (y_norm + 1)*(%.6f - %.6f)/2 + %.6f\n', ...
        outputMax, outputMin, outputMin);
else
    fprintf('  Thickness = y_norm (no denormalization needed)\n');
end

equation.inputWeights = IW;
equation.hiddenBiases = b1;
equation.outputWeights = LW;
equation.outputBias = b2;
equation.inputMin = inputMin;
equation.inputMax = inputMax;
equation.outputMin = outputMin;
equation.outputMax = outputMax;
equation.selectedFeatures = selectedFeatures;
equation.numHidden = numHidden;

equation.fullEquation = {
    sprintf('Thickness = f(Features: %s)', mat2str(selectedFeatures)),
    sprintf('Network: %d inputs -> %d hidden (tansig) -> 1 output (linear)', numInputs, numHidden),
    'Step 1: Normalize inputs to [-1, 1]',
    'Step 2: Hidden layer = tansig(W_input * x_norm + b_hidden)',
    'Step 3: Output = W_output * hidden + b_output',
    'Step 4: Denormalize output to original scale'
};

fprintf('\n--- END OF ANN MODEL ---\n\n');
end
