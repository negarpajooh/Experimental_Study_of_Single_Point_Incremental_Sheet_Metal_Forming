function out = ANN_toolbox(x, t)
trainFcn = 'trainlm';
hiddenLayerSize = 10;
net = fitnet(hiddenLayerSize, trainFcn);

net.input.processFcns = {'removeconstantrows','mapminmax'};
net.output.processFcns = {'removeconstantrows','mapminmax'};

net.divideFcn = 'dividerand';
net.divideMode = 'sample';
net.divideParam.trainRatio = 70/100;
net.divideParam.valRatio = 15/100;
net.divideParam.testRatio = 15/100;

net.performFcn = 'mse';
net.trainParam.showWindow = false;
net.trainParam.epochs = 500;
net.trainParam.max_fail = 20;
net.trainParam.min_grad = 1e-10;

try
    [net, tr] = train(net, x, t);
    y = net(x);
    e = t - y;
    performance = perform(net, t, y);
    
    trainTargets = t(:, tr.trainInd);
    valTargets = t(:, tr.valInd);
    testTargets = t(:, tr.testInd);
    
    trainOutputs = y(:, tr.trainInd);
    valOutputs = y(:, tr.valInd);
    testOutputs = y(:, tr.testInd);
    
    if ~isempty(trainTargets)
        trainPerformance = perform(net, trainTargets, trainOutputs);
    else
        trainPerformance = inf;
    end
    
    if ~isempty(valTargets)
        valPerformance = perform(net, valTargets, valOutputs);
    else
        valPerformance = inf;
    end
    
    if ~isempty(testTargets)
        testPerformance = perform(net, testTargets, testOutputs);
    else
        testPerformance = inf;
    end
    
catch ME
    warning('ANN training failed: %s', ME.message);
    net = [];
    e = zeros(size(t));
    performance = inf;
    trainTargets = [];
    valTargets = [];
    testTargets = [];
    trainPerformance = inf;
    valPerformance = inf;
    testPerformance = inf;
end

out.net = net;
out.error = e;
out.performance = performance;
out.trainTargets = trainTargets;
out.valTargets = valTargets;
out.testTargets = testTargets;
out.trainPerformance = trainPerformance;
out.valPerformance = valPerformance;
out.testPerformance = testPerformance;
end