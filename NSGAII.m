clc;clear;clearvars;close all;fclose('all');drawnow;
maxNumCompThreads('automatic');delete(gcp('nocreate'));
format compact;format long;warning off;tic

global data VarMax nVar Accuracy Recall Precision ANN MSE...
        excel output outputNormal col row nxx strain_ann

%% Load Data
data=xlsread('TPIF1.xlsx');
[row,col]=size(data);
for ii=1:6
%% Problem Definition
CostFunction=@(x) Dr(x);
VarMin=1;
VarMax=col-1;
nVar=1;
VarSize=[1 1];

% Initialize with random feature
numfeatures=randi([1,VarMax-1]);
nxx=randperm(VarMax,min(numfeatures,VarMax));

% Test cost function
nObj=CostFunction(nxx);

%% NSGA-II Parameters
MaxIt=10;
nPop=100;
pCrossover=0.7;
nCrossover=2*round(pCrossover*nPop/2);
pMutation=0.4;
nMutation=round(pMutation*nPop);
mu=0.02;
sigma=0.1*(VarMax-VarMin);
%% Initialization
empty_individual.Position=[];
empty_individual.Cost=[];
empty_individual.Rank=[];
empty_individual.DominationSet=[];
empty_individual.DominatedCount=[];
empty_individual.CrowdingDistance=[];

pop=repmat(empty_individual,nPop,1);

% Store best solutions over iterations
bestSolutions = struct();
iterationHistory = struct();
iterationHistory.Accuracy = zeros(MaxIt,1);
iterationHistory.Recall = zeros(MaxIt,1);
iterationHistory.Precision = zeros(MaxIt,1);
iterationHistory.MSE = zeros(MaxIt,1);
iterationHistory.NumFeatures = zeros(MaxIt,1);

for i=1:nPop  
    % Random number of features (1 to VarMax)
    nFeatures = randi([1, VarMax]);
    pop(i).Position=randperm(VarMax, nFeatures);
    pop(i).Cost=CostFunction(pop(i).Position);    
end

% Non-Dominated Sorting
[pop, F]=NonDominatedSorting(pop);
pop=CalcCrowdingDistance(pop,F);
[pop, F]=SortPopulation(pop);

%% NSGA-II Main Loop
for it=1:MaxIt  
    % Crossover
    popc=repmat(empty_individual,nCrossover/2,2);
    for k=1:nCrossover/2
        i1=randi([1 nPop]);
        p1=pop(i1);
        i2=randi([1 nPop]);
        p2=pop(i2);
        
        [popc(k,1).Position, popc(k,2).Position]=Crossover(p1.Position,p2.Position,VarMax);
        
        popc(k,1).Cost=CostFunction(popc(k,1).Position);
        popc(k,2).Cost=CostFunction(popc(k,2).Position);     
    end
    popc=popc(:);
    
    % Mutation
    popm=repmat(empty_individual,nMutation,1);
    for k=1:nMutation     
        i=randi([1 nPop]);
        p=pop(i);
        
        popm(k).Position=Mutate(p.Position,mu,sigma,VarMax);
        popm(k).Cost=CostFunction(popm(k).Position);
    end 
    
    % Merge
    pop=[pop; popc; popm]; 
    
    % Non-Dominated Sorting
    [pop, F]=NonDominatedSorting(pop);
    pop=CalcCrowdingDistance(pop,F);
    [pop, F]=SortPopulation(pop); 
    
    % Truncate
    pop=pop(1:nPop); 
    
    % Final sorting
    [pop, F]=NonDominatedSorting(pop);
    pop=CalcCrowdingDistance(pop,F);
    [pop, F]=SortPopulation(pop);
    
    % Store F1
    F1=pop(F{1});
    
    % Find best solution correctly
    costs_matrix = reshape([F1.Cost], [], length(F1));
    weights = [0.4, 0.3, 0.2, 0.1, 0.0, 0.0]';
    weighted_costs = weights' * costs_matrix;
    [~, bestIdx_iter] = min(weighted_costs);
    
    % Store best of this iteration
    bestSolutions(it).Features = F1(bestIdx_iter).Position;
    bestSolutions(it).Cost = F1(bestIdx_iter).Cost;
    
    % Store iteration history
    iterationHistory.Accuracy(it) = -F1(bestIdx_iter).Cost(1);
    iterationHistory.Recall(it) = -F1(bestIdx_iter).Cost(2);
    iterationHistory.Precision(it) = -F1(bestIdx_iter).Cost(3);
    iterationHistory.MSE(it) = F1(bestIdx_iter).Cost(4);
    iterationHistory.NumFeatures(it) = numel(F1(bestIdx_iter).Position);
    
    % Display
    disp(['Iteration ' num2str(it) ': Number of F1 Members = ' num2str(numel(F1))]);
    disp(['  Best Accuracy: ' num2str(iterationHistory.Accuracy(it)*100, '%.2f') '%']);
    disp(['  Features: ' num2str(iterationHistory.NumFeatures(it))]);
    
    % Plot
    figure(1);
    PlotCosts(F1); 
end

%% Select Best Solution from Final Pareto Front
F1_final = pop(F{1});
costs_F1 = reshape([F1_final.Cost], [], length(F1_final));

% Multi-criteria decision making: weighted sum
weights = [0.4, 0.3, 0.2, 0.1, 0.0, 0.0]';
weighted_cost = weights' * costs_F1;
[~, bestIdx] = min(weighted_cost);

bestSolution = F1_final(bestIdx);
bestFeatures = bestSolution.Position;

disp(' ');
disp('=================================================');
disp('           OPTIMAL SOLUTION FOUND');
disp('=================================================');
disp(['Selected Features: ' num2str(bestFeatures)]);
disp(['Number of Features: ' num2str(length(bestFeatures))]);
disp(['Accuracy:  ' num2str(-bestSolution.Cost(1)*100, '%.2f') '%']);
disp(['Recall:    ' num2str(-bestSolution.Cost(2)*100, '%.2f') '%']);
disp(['Precision: ' num2str(-bestSolution.Cost(3)*100, '%.2f') '%']);
disp(['MSE:       ' num2str(bestSolution.Cost(4))]);
disp('=================================================');

%% Train Final Model with Best Features
x_best = data(:, bestFeatures)';
y_best = data(:, col)';

ANN_final = ANN_toolbox(x_best, y_best);
output_final = ANN_final.net(x_best);

[Acc_final, Rec_final, Prec_final, TPR, FPR, AUC, ConfMat] = ROCchart_Enhanced(y_best, output_final);
MSE_final = mean((y_best - output_final).^2);
R2_final = 1 - sum((y_best - output_final).^2) / sum((y_best - mean(y_best)).^2);

%% Extract ANN Mathematical Function
fprintf('\n=================================================\n');
fprintf('      ANN MATHEMATICAL FUNCTION\n');
fprintf('=================================================\n');
annEquation = extractANNEquation(ANN_final.net, bestFeatures);

%% Results Storage
Result.costs_F1=costs_F1;
Result.accuracy = Acc_final;
Result.recall = Rec_final;
Result.precision = Prec_final;
Result.mse = MSE_final;
Result.R2 = R2_final;
Result.feature = bestFeatures;
Result.numFeatures = length(bestFeatures);
Result.pop = pop;
Result.F1 = F1_final;  % ✅ Final Pareto Front saved here
Result.F1_ParetoFront = F1_final;  % ✅ Duplicate with clearer name
Result.bestSolution = bestSolution;
Result.ANN = ANN_final.net;
Result.excel = data;
Result.output = output_final;
Result.experimental = y_best;
Result.Error = ANN_final.error;
Result.performance = ANN_final.performance;
Result.nPop = nPop;
Result.trainTargets = ANN_final.trainTargets;
Result.valTargets = ANN_final.valTargets;
Result.testTargets = ANN_final.testTargets;
Result.iterationHistory = iterationHistory;
Result.bestSolutions = bestSolutions;
Result.TPR = TPR;
Result.FPR = FPR;
Result.AUC = AUC;
Result.ConfusionMatrix = ConfMat;
Result.ANNEquation = annEquation;
Elapsed_time = toc/60;
Result.timeSimulation = Elapsed_time;
% Save results
save(['Results_', num2str(ii), '.mat'], 'Result');
end
disp(' ');
disp(['Total optimization time: ' num2str(Elapsed_time) ' minutes']);

