%% ========================================================================
%%  COMPREHENSIVE VISUALIZATION FOR 6 NSGA-II SIMULATION RESULTS
%%  Complete Standalone Code with Line-by-Line Documentation
%% ========================================================================

% Clear workspace and prepare environment
clear;           % Clear all variables
clc;             % Clear command window
close all;       % Close all figures

%% ========================================================================
%%  SECTION 1: LOAD ALL SIMULATION RESULTS
%% ========================================================================

fprintf('========================================\n');
fprintf('LOADING 6 SIMULATION RESULTS\n');
fprintf('========================================\n\n');

% Define file names for 6 simulation results
output = {'Results_1.mat', 'Results_2.mat', 'Results_3.mat', ...
          'Results_4.mat', 'Results_5.mat', 'Results_6.mat'};

% Define distinct colors for each simulation (6 colors)
colors = [0.0 0.4 0.8;      % Sim 1: Deep Blue
          1.0 0.0 0.0;      % Sim 2: Red
          0.0 0.6 0.0;      % Sim 3: Dark Green
          1.0 0.5 0.0;      % Sim 4: Orange
          0.6 0.0 0.6;      % Sim 5: Purple
          0.0 0.8 0.8];     % Sim 6: Cyan

% Define line styles for each simulation (6 styles)
lineStyles = {'--', '-', '-', '-', '-', '-'};

% Define markers for each simulation (6 markers)
markers = {'o', 's', 'd', 'p', 'v', '>'};

% Verify all files exist
for i = 1:6
    if ~exist(output{i}, 'file')
        error('File %s not found!', output{i});
    end
end

fprintf('All 6 result files found!\n\n');

%% ========================================================================
%%  SECTION 2: CREATE FIGURE WINDOWS
%% ========================================================================

fprintf('Creating figure windows...\n\n');

% Figure 1: Thickness Prediction Comparison
fig1 = figure('Color', 'w', 'Position', [100, 100, 1200, 600]);
hold on; box on; grid on;

% Figure 2: ROC Curves
fig2 = figure('Color', 'w', 'Position', [150, 150, 1000, 800]);
hold on; box on; grid minor;
% Plot diagonal reference line for random classifier
plot([0 1], [0 1], 'k--', 'LineWidth', 2, 'DisplayName', 'Random Classifier');

% Figure 3: Confusion Matrices (will be subplots)
fig3 = figure('Color', 'w', 'Position', [200, 200, 1400, 900]);

% Figure 4: Performance Metrics Comparison
fig4 = figure('Color', 'w', 'Position', [250, 250, 1200, 600]);

% Figure 5: ANN Network Architecture (will show 6 architectures)
fig5 = figure('Color', 'w', 'Position', [300, 300, 1400, 900]);

% Figure 6: 3D Pareto Fronts
fig6 = figure('Color', 'w', 'Position', [350, 350, 1400, 900]);

% Figure 7: Accuracy vs MSE Trade-off
fig7 = figure('Color', 'w', 'Position', [400, 400, 1200, 600]);

% Figure 8: Iteration History Comparison
fig8 = figure('Color', 'w', 'Position', [450, 450, 1400, 900]);

% Figure 9: Feature Selection Comparison
fig9 = figure('Color', 'w', 'Position', [500, 500, 1200, 800]);

% Figure 10: R² and MSE Comparison
fig10 = figure('Color', 'w', 'Position', [550, 550, 1200, 600]);

%% ========================================================================
%%  SECTION 3: MAIN LOOP - PROCESS EACH SIMULATION
%% ========================================================================

fprintf('Processing simulations...\n');

% Storage for aggregated data (FIXED: Changed to 6 simulations)
all_accuracy = zeros(6, 1);
all_recall = zeros(6, 1);
all_precision = zeros(6, 1);
all_mse = zeros(6, 1);
all_r2 = zeros(6, 1);
all_features = cell(6, 1);
all_n_features = zeros(6, 1);
all_auc = zeros(6, 1);
all_time = zeros(6, 1);

% Loop through each simulation
for i = 1:6
    fprintf('  Processing Simulation %d...\n', i);
    
    % Load result file
    load(output{i});
    
    % Extract key variables from Result structure
    y_best = Result.experimental;         % Experimental (true) values
    output_final = Result.output;         % Predicted values
    FPR = Result.FPR;                     % False Positive Rate (for ROC)
    TPR = Result.TPR;                     % True Positive Rate (for ROC)
    AUC = Result.AUC;                     % Area Under Curve
    ConfMat = Result.ConfusionMatrix;    % Confusion matrix
    Acc_final = Result.accuracy;         % Accuracy
    Rec_final = Result.recall;           % Recall (Sensitivity)
    Prec_final = Result.precision;       % Precision
    MSE_final = Result.mse;              % Mean Squared Error
    R2_final = Result.R2;                % R-squared
    bestFeatures = Result.feature;       % Selected features
    costs_F1 = Result.costs_F1;          % Pareto front costs
    ANN_net = Result.ANN;                % Neural network
    iterationHistory = Result.iterationHistory; % Optimization history
    Elapsed_time = Result.timeSimulation; % Simulation time
    
    % Store aggregated data
    all_accuracy(i) = Acc_final;
    all_recall(i) = Rec_final;
    all_precision(i) = Prec_final;
    all_mse(i) = MSE_final;
    all_r2(i) = R2_final;
    all_features{i} = bestFeatures;
    all_n_features(i) = length(bestFeatures);
    all_auc(i) = AUC;
    all_time(i) = Elapsed_time;
    
    % ====================================================================
    %  FIGURE 1: THICKNESS PREDICTION
    % ====================================================================
    figure(fig1);
    
    % Plot experimental data only once (from first simulation)
    if i == 1
        plot(y_best, 'ko-', 'MarkerFaceColor', 'k', 'LineWidth', 1.5, ...
            'DisplayName', 'Experimental');
    end
    
    % Plot predicted values for this simulation
    plot(output_final, 'Color', colors(i,:), 'LineStyle', lineStyles{i}, ...
        'Marker', markers{i}, 'LineWidth', 1.5, ...
        'MarkerIndices', 1:10:length(output_final), ...
        'DisplayName', ['Sim ', num2str(i)]);
    
    % ====================================================================
    %  FIGURE 2: ROC CURVES
    % ====================================================================
    figure(fig2);
    
    % Plot ROC curve for this simulation
    plot(FPR, TPR, 'Color', colors(i,:), 'LineStyle', lineStyles{i}, ...
        'LineWidth', 2, ...
        'DisplayName', ['Sim ', num2str(i), ' (AUC=', num2str(AUC, '%.3f'), ')']);
    
    % ====================================================================
    %  FIGURE 3: CONFUSION MATRICES (6 SUBPLOTS)
    % ====================================================================
    figure(fig3);
    
    % Create subplot for this simulation
    subplot(2, 3, i);
    
    % Extract confusion matrix values
    TN = ConfMat(1,1);
    FP = ConfMat(1,2);
    FN = ConfMat(2,1);
    TP = ConfMat(2,2);
    total_samples = TN + FP + FN + TP;
    
    % Calculate percentages
    TN_percent = (TN / total_samples) * 100;
    FP_percent = (FP / total_samples) * 100;
    FN_percent = (FN / total_samples) * 100;
    TP_percent = (TP / total_samples) * 100;
    
    % Define colors (classical blue/pink scheme)
    blue_light = [0.7, 0.85, 0.95];
    blue_dark = [0.2, 0.5, 0.8];
    pink_light = [1.0, 0.8, 0.85];
    pink_dark = [0.95, 0.4, 0.5];
    
    % Normalize for intensity
    max_val = max([TN, FP, FN, TP]);
    TN_intensity = TN / max_val;
    FP_intensity = FP / max_val;
    FN_intensity = FN / max_val;
    TP_intensity = TP / max_val;
    
    % Interpolate colors
    TN_color = blue_light + (blue_dark - blue_light) * TN_intensity;
    TP_color = blue_light + (blue_dark - blue_light) * TP_intensity;
    FP_color = pink_light + (pink_dark - pink_light) * FP_intensity;
    FN_color = pink_light + (pink_dark - pink_light) * FN_intensity;
    
    % Draw rectangles
    hold on;
    rectangle('Position', [0.5, 0.5, 1, 1], 'FaceColor', TN_color, ...
        'EdgeColor', 'k', 'LineWidth', 2);
    rectangle('Position', [1.5, 0.5, 1, 1], 'FaceColor', FP_color, ...
        'EdgeColor', 'k', 'LineWidth', 2);
    rectangle('Position', [0.5, 1.5, 1, 1], 'FaceColor', FN_color, ...
        'EdgeColor', 'k', 'LineWidth', 2);
    rectangle('Position', [1.5, 1.5, 1, 1], 'FaceColor', TP_color, ...
        'EdgeColor', 'k', 'LineWidth', 2);
    
    % Add text labels
    text(1, 1, sprintf('%d\n%.1f%%', TN, TN_percent), ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontWeight', 'bold');
    text(2, 1, sprintf('%d\n%.1f%%', FP, FP_percent), ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontWeight', 'bold');
    text(1, 2, sprintf('%d\n%.1f%%', FN, FN_percent), ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontWeight', 'bold');
    text(2, 2, sprintf('%d\n%.1f%%', TP, TP_percent), ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontWeight', 'bold');
    
    % Format subplot
    xlim([0.5, 2.5]); ylim([0.5, 2.5]);
    set(gca, 'XTick', [1, 2], 'YTick', [1, 2]);
    set(gca, 'XTickLabel', {'No Crack', 'Crack'});
    set(gca, 'YTickLabel', {'No Crack', 'Crack'});
    set(gca, 'YDir', 'reverse');
    xlabel('Predicted Class', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('True Class', 'FontSize', 11, 'FontWeight', 'bold');
    title(['Simulation ', num2str(i)], 'FontSize', 13, 'FontWeight', 'bold');
    axis square; box on;
    
    % ====================================================================
    %  FIGURE 5: ANN ARCHITECTURE (6 SUBPLOTS)
    % ====================================================================
    figure(fig5);
    subplot(2, 3, i);
    
    % Plot network architecture
    try
        view(ANN_net);
        title(['Simulation ', num2str(i), ' - ', num2str(length(bestFeatures)), ' Features'], ...
            'FontSize', 12, 'FontWeight', 'bold');
    catch
        % If view fails, create simple text display
        axis off;
        text(0.5, 0.5, sprintf('Simulation %d\nFeatures: %d\nHidden Neurons: 10', ...
            i, length(bestFeatures)), ...
            'HorizontalAlignment', 'center', 'FontSize', 12);
    end
    
    % ====================================================================
    %  FIGURE 6: 3D PARETO FRONTS (6 SUBPLOTS)
    % ====================================================================
    figure(fig6);
    subplot(2, 3, i);
    
    % Check if we have enough objectives for 3D plot
    if size(costs_F1, 1) >= 3
        scatter3(-costs_F1(1,:)*100, -costs_F1(2,:)*100, -costs_F1(3,:)*100, ...
            100, 'filled', 'MarkerFaceColor', colors(i,:), ...
            'MarkerEdgeColor', 'k', 'LineWidth', 1);
        hold on;
        scatter3(Acc_final*100, Rec_final*100, Prec_final*100, 300, 'p', ...
            'filled', 'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 2);
        xlabel('Accuracy (%)', 'FontSize', 10, 'FontWeight', 'bold');
        ylabel('Recall (%)', 'FontSize', 10, 'FontWeight', 'bold');
        zlabel('Precision (%)', 'FontSize', 10, 'FontWeight', 'bold');
        title(['Sim ', num2str(i)], 'FontSize', 12, 'FontWeight', 'bold');
        grid on; box on;
        view(45, 30);
    end
    
    % ====================================================================
    %  FIGURE 7: ACCURACY VS MSE TRADE-OFF (6 SUBPLOTS)
    % ====================================================================
    figure(fig7);
    subplot(2, 3, i);
    
    if size(costs_F1, 1) >= 4
        scatter(-costs_F1(1,:)*100, costs_F1(4,:), 100, 'filled', ...
            'MarkerFaceColor', colors(i,:), 'MarkerEdgeColor', 'k', 'LineWidth', 1);
        hold on;
        scatter(Acc_final*100, MSE_final, 300, 'p', 'filled', ...
            'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 2);
        xlabel('Accuracy (%)', 'FontSize', 10, 'FontWeight', 'bold');
        ylabel('MSE', 'FontSize', 10, 'FontWeight', 'bold');
        title(['Sim ', num2str(i)], 'FontSize', 12, 'FontWeight', 'bold');
        grid on; box on;
    end
    
    % ====================================================================
    %  FIGURE 8: ITERATION HISTORY (COMBINED PLOT)
    % ====================================================================
    figure(fig8);
    
    % Best accuracy per iteration (subplot 1)
    subplot(2, 2, 1);
    hold on;
    if isfield(iterationHistory, 'bestAccuracy')
        plot(iterationHistory.bestAccuracy * 100, 'Color', colors(i,:), ...
            'LineStyle', lineStyles{i}, 'LineWidth', 2, ...
            'DisplayName', ['Sim ', num2str(i)]);
    end
    
    % Best MSE per iteration (subplot 2)
    subplot(2, 2, 2);
    hold on;
    if isfield(iterationHistory, 'bestMSE')
        semilogy(iterationHistory.bestMSE, 'Color', colors(i,:), ...
            'LineStyle', lineStyles{i}, 'LineWidth', 2, ...
            'DisplayName', ['Sim ', num2str(i)]);
    end
    
    % Pareto front size (subplot 3)
    subplot(2, 2, 3);
    hold on;
    if isfield(iterationHistory, 'paretoSize')
        plot(iterationHistory.paretoSize, 'Color', colors(i,:), ...
            'LineStyle', lineStyles{i}, 'LineWidth', 2, ...
            'DisplayName', ['Sim ', num2str(i)]);
    end
    
    % Number of features (subplot 4)
    subplot(2, 2, 4);
    hold on;
    if isfield(iterationHistory, 'numFeatures')
        plot(iterationHistory.numFeatures, 'Color', colors(i,:), ...
            'LineStyle', lineStyles{i}, 'LineWidth', 2, ...
            'DisplayName', ['Sim ', num2str(i)]);
    end
    
end

fprintf('All simulations processed!\n\n');

%% ========================================================================
%%  SECTION 4: FINALIZE INDIVIDUAL FIGURES
%% ========================================================================

fprintf('Finalizing figures...\n\n');

% --- FIGURE 1: THICKNESS PREDICTION ---
figure(fig1);
xlabel('Sample Index', 'FontSize', 13, 'FontWeight', 'bold');
ylabel('Thickness (mm)', 'FontSize', 13, 'FontWeight', 'bold');
title('Thickness Prediction: 6 Simulations Comparison', 'FontSize', 14, 'FontWeight', 'bold');
legend('Location', 'southoutside', 'Orientation', 'horizontal');
set(gca, 'FontSize', 12, 'LineWidth', 1.2);

% --- FIGURE 2: ROC CURVES ---
figure(fig2);
xlabel('False Positive Rate', 'FontSize', 14, 'FontWeight', 'bold');
ylabel('True Positive Rate', 'FontSize', 14, 'FontWeight', 'bold');
title('ROC Curves: 6 Simulations Comparison', 'FontSize', 16, 'FontWeight', 'bold');
legend('Location', 'southeast', 'FontSize', 11);
set(gca, 'FontSize', 13, 'LineWidth', 1.5);
axis square;

% --- FIGURE 3: CONFUSION MATRICES ---
figure(fig3);
sgtitle('Confusion Matrices: 6 Simulations', 'FontSize', 18, 'FontWeight', 'bold');

% --- FIGURE 5: ANN ARCHITECTURES ---
figure(fig5);
sgtitle('ANN Architectures: 6 Simulations', 'FontSize', 18, 'FontWeight', 'bold');

% --- FIGURE 6: 3D PARETO FRONTS ---
figure(fig6);
sgtitle('3D Pareto Fronts: 6 Simulations', 'FontSize', 18, 'FontWeight', 'bold');

% --- FIGURE 7: ACCURACY VS MSE ---
figure(fig7);
sgtitle('Accuracy vs MSE Trade-off: 6 Simulations', 'FontSize', 18, 'FontWeight', 'bold');

% --- FIGURE 8: ITERATION HISTORY ---
figure(fig8);

subplot(2, 2, 1);
xlabel('Iteration', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Best Accuracy (%)', 'FontSize', 11, 'FontWeight', 'bold');
title('Accuracy Convergence', 'FontSize', 13, 'FontWeight', 'bold');
legend('Location', 'best', 'FontSize', 9);
grid on; box on;

subplot(2, 2, 2);
xlabel('Iteration', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Best MSE (log scale)', 'FontSize', 11, 'FontWeight', 'bold');
title('MSE Convergence', 'FontSize', 13, 'FontWeight', 'bold');
legend('Location', 'best', 'FontSize', 9);
grid on; box on;

subplot(2, 2, 3);
xlabel('Iteration', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Pareto Front Size', 'FontSize', 11, 'FontWeight', 'bold');
title('Pareto Front Evolution', 'FontSize', 13, 'FontWeight', 'bold');
legend('Location', 'best', 'FontSize', 9);
grid on; box on;

subplot(2, 2, 4);
xlabel('Iteration', 'FontSize', 11, 'FontWeight', 'bold');
ylabel('Number of Features', 'FontSize', 11, 'FontWeight', 'bold');
title('Feature Selection Evolution', 'FontSize', 13, 'FontWeight', 'bold');
legend('Location', 'best', 'FontSize', 9);
grid on; box on;

sgtitle('Optimization History: 6 Simulations', 'FontSize', 18, 'FontWeight', 'bold');

%% ========================================================================
%%  SECTION 5: CREATE AGGREGATE COMPARISON FIGURES
%% ========================================================================

% --- FIGURE 4: PERFORMANCE METRICS COMPARISON (BAR CHART) ---
figure(fig4);

% Create data matrix
metrics_names = {'Accuracy', 'Recall', 'Precision'};
metrics_data = [all_accuracy * 100, all_recall * 100, all_precision * 100];

% Calculate bar positions
n_sims = 6;
n_metrics = 3;
bar_width = 0.12;  % Adjusted width for 6 bars
group_gap = 1;     % Gap between metric groups

% Create manual bar positions
bar_handles = [];

for metric = 1:n_metrics
    % Base position for this metric group
    base_x = (metric - 1) * group_gap + metric;
    
    % Plot bars for all 6 simulations
    for sim = 1:n_sims
        x_pos = base_x + (sim - 1) * bar_width;
        
        % Create individual bar
        h = bar(x_pos, metrics_data(sim, metric), bar_width, ...
            'FaceColor', colors(sim, :), 'EdgeColor', 'k', 'LineWidth', 1.5);
        hold on;
        
        % Store handle for first metric only (for legend)
        if metric == 1
            bar_handles(sim) = h;
        end
    end
end

% Set x-axis
xlim([0.5, n_metrics * group_gap + n_metrics + 0.5]);
xtick_positions = [];
for metric = 1:n_metrics
    base_x = (metric - 1) * group_gap + metric;
    xtick_positions(metric) = base_x + 2.5 * bar_width;  % Center of group
end
set(gca, 'XTick', xtick_positions, 'XTickLabel', metrics_names);

% Labels and formatting
ylabel('Percentage (%)', 'FontSize', 13, 'FontWeight', 'bold');
title('Classification Metrics: 6 Simulations Comparison', ...
    'FontSize', 15, 'FontWeight', 'bold');
ylim([0, 105]);
grid on; box on;

% Create legend with proper colors
legend_labels = cell(n_sims, 1);
for i = 1:n_sims
    legend_labels{i} = ['Sim ', num2str(i)];
end
legend(bar_handles, legend_labels, 'Location', 'southoutside', ...
    'Orientation', 'horizontal', 'FontSize', 11);
set(gca, 'FontSize', 12, 'LineWidth', 1.5);

% --- FIGURE 9: FEATURE SELECTION HEATMAP ---
figure(fig9);

% Determine total number of features (from first simulation)
load(output{1});
max_feature_idx = size(Result.excel, 2) - 1;

% Create binary matrix: rows = simulations, columns = features (FIXED: 6 rows)
feature_matrix = zeros(6, max_feature_idx);

for i = 1:6
    selected_features = all_features{i};
    feature_matrix(i, selected_features) = 1;
end

% Create heatmap
imagesc(feature_matrix);
colormap([1 1 1; 0.3 0.6 0.9]);  % White = not selected, Blue = selected

% Labels
xlabel('Feature Index', 'FontSize', 13, 'FontWeight', 'bold');
ylabel('Simulation', 'FontSize', 13, 'FontWeight', 'bold');
title('Feature Selection Pattern: 6 Simulations', 'FontSize', 15, 'FontWeight', 'bold');
set(gca, 'YTick', 1:6, 'YTickLabel', 1:6);  % FIXED: 1:6
colorbar('Ticks', [0.25, 0.75], 'TickLabels', {'Not Selected', 'Selected'});
set(gca, 'FontSize', 12, 'LineWidth', 1.5);

% --- FIGURE 10: R² AND MSE COMPARISON (DUAL BAR CHART) ---
figure(fig10);

% Subplot 1: R² comparison
subplot(1, 2, 1);
bar_r2 = bar(all_r2, 'EdgeColor', 'k', 'LineWidth', 1.5);
% Properly set colors for individual bars
bar_r2.FaceColor = 'flat';
bar_r2.CData = colors;  % Assign all 6 colors at once
set(gca, 'XTickLabel', 1:6);  % FIXED: 1:6
xlabel('Simulation', 'FontSize', 13, 'FontWeight', 'bold');
ylabel('R²', 'FontSize', 13, 'FontWeight', 'bold');
title('R² Comparison', 'FontSize', 14, 'FontWeight', 'bold');

% Increase ylim to make room for text labels
ylim([0, max(all_r2) * 1.15]);

grid on; box on;

% Add value labels with proper positioning
for i = 1:6
    text(i, all_r2(i) + max(all_r2)*0.05, sprintf('%.4f', all_r2(i)), ...
        'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');
end

% Subplot 2: MSE comparison
subplot(1, 2, 2);
bar_mse = bar(all_mse, 'EdgeColor', 'k', 'LineWidth', 1.5);
% Properly set colors for individual bars
bar_mse.FaceColor = 'flat';
bar_mse.CData = colors;  % Assign all 6 colors at once
set(gca, 'XTickLabel', 1:6);  % FIXED: 1:6
xlabel('Simulation', 'FontSize', 13, 'FontWeight', 'bold');
ylabel('MSE', 'FontSize', 13, 'FontWeight', 'bold');
title('MSE Comparison', 'FontSize', 14, 'FontWeight', 'bold');

% Increase ylim to make room for text labels
ylim([0, max(all_mse) * 1.15]);

grid on; box on;

% Add value labels with proper positioning
for i = 1:6
    text(i, all_mse(i) + max(all_mse)*0.05, sprintf('%.6f', all_mse(i)), ...
        'HorizontalAlignment', 'center', 'FontSize', 10, 'FontWeight', 'bold');
end

sgtitle('Regression Performance: 6 Simulations', 'FontSize', 16, 'FontWeight', 'bold');

%% ========================================================================
%%  SECTION 6: SAVE ALL FIGURES
%% ========================================================================

fprintf('Saving all figures...\n\n');

% Save Figure 1
print(fig1, 'Fig1_Thickness_Comparison', '-dpng', '-r600');
saveas(fig1, 'Fig1_Thickness_Comparison.fig');

% Save Figure 2
print(fig2, 'Fig2_ROC_Comparison', '-dpng', '-r600');
saveas(fig2, 'Fig2_ROC_Comparison.fig');

% Save Figure 3
print(fig3, 'Fig3_Confusion_Matrices', '-dpng', '-r600');
saveas(fig3, 'Fig3_Confusion_Matrices.fig');

% Save Figure 4
print(fig4, 'Fig4_Metrics_Comparison', '-dpng', '-r600');
saveas(fig4, 'Fig4_Metrics_Comparison.fig');

% Save Figure 5
print(fig5, 'Fig5_ANN_Architectures', '-dpng', '-r600');
saveas(fig5, 'Fig5_ANN_Architectures.fig');

% Save Figure 6
print(fig6, 'Fig6_Pareto_Fronts_3D', '-dpng', '-r600');
saveas(fig6, 'Fig6_Pareto_Fronts_3D.fig');

% Save Figure 7
print(fig7, 'Fig7_Accuracy_vs_MSE', '-dpng', '-r600');
saveas(fig7, 'Fig7_Accuracy_vs_MSE.fig');

% Save Figure 8
print(fig8, 'Fig8_Iteration_History', '-dpng', '-r600');
saveas(fig8, 'Fig8_Iteration_History.fig');

% Save Figure 9
print(fig9, 'Fig9_Feature_Selection_Heatmap', '-dpng', '-r600');
saveas(fig9, 'Fig9_Feature_Selection_Heatmap.fig');

% Save Figure 10
print(fig10, 'Fig10_R2_MSE_Comparison', '-dpng', '-r600');
saveas(fig10, 'Fig10_R2_MSE_Comparison.fig');

fprintf('All figures saved in PNG and FIG formats!\n\n');

%% ========================================================================
%%  SECTION 7: DISPLAY SUMMARY STATISTICS
%% ========================================================================

fprintf('========================================\n');
fprintf('SUMMARY STATISTICS (6 SIMULATIONS)\n');
fprintf('========================================\n\n');

fprintf('ACCURACY:\n');
fprintf('  Mean:   %.2f%%\n', mean(all_accuracy) * 100);
fprintf('  Std:    %.2f%%\n', std(all_accuracy) * 100);
fprintf('  Min:    %.2f%% (Sim %d)\n', min(all_accuracy) * 100, find(all_accuracy == min(all_accuracy), 1));
fprintf('  Max:    %.2f%% (Sim %d)\n\n', max(all_accuracy) * 100, find(all_accuracy == max(all_accuracy), 1));

fprintf('RECALL:\n');
fprintf('  Mean:   %.2f%%\n', mean(all_recall) * 100);
fprintf('  Std:    %.2f%%\n', std(all_recall) * 100);
fprintf('  Min:    %.2f%% (Sim %d)\n', min(all_recall) * 100, find(all_recall == min(all_recall), 1));
fprintf('  Max:    %.2f%% (Sim %d)\n\n', max(all_recall) * 100, find(all_recall == max(all_recall), 1));

fprintf('PRECISION:\n');
fprintf('  Mean:   %.2f%%\n', mean(all_precision) * 100);
fprintf('  Std:    %.2f%%\n', std(all_precision) * 100);
fprintf('  Min:    %.2f%% (Sim %d)\n', min(all_precision) * 100, find(all_precision == min(all_precision), 1));
fprintf('  Max:    %.2f%% (Sim %d)\n\n', max(all_precision) * 100, find(all_precision == max(all_precision), 1));

fprintf('MSE:\n');
fprintf('  Mean:   %.6f\n', mean(all_mse));
fprintf('  Std:    %.6f\n', std(all_mse));
fprintf('  Min:    %.6f (Sim %d)\n', min(all_mse), find(all_mse == min(all_mse), 1));
fprintf('  Max:    %.6f (Sim %d)\n\n', max(all_mse), find(all_mse == max(all_mse), 1));

fprintf('R²:\n');
fprintf('  Mean:   %.4f\n', mean(all_r2));
fprintf('  Std:    %.4f\n', std(all_r2));
fprintf('  Min:    %.4f (Sim %d)\n', min(all_r2), find(all_r2 == min(all_r2), 1));
fprintf('  Max:    %.4f (Sim %d)\n\n', max(all_r2), find(all_r2 == max(all_r2), 1));

fprintf('AUC:\n');
fprintf('  Mean:   %.4f\n', mean(all_auc));
fprintf('  Std:    %.4f\n', std(all_auc));
fprintf('  Min:    %.4f (Sim %d)\n', min(all_auc), find(all_auc == min(all_auc), 1));
fprintf('  Max:    %.4f (Sim %d)\n\n', max(all_auc), find(all_auc == max(all_auc), 1));

fprintf('NUMBER OF FEATURES:\n');
fprintf('  Mean:   %.1f\n', mean(all_n_features));
fprintf('  Std:    %.1f\n', std(all_n_features));
fprintf('  Min:    %d (Sim %d)\n', min(all_n_features), find(all_n_features == min(all_n_features), 1));
fprintf('  Max:    %d (Sim %d)\n\n', max(all_n_features), find(all_n_features == max(all_n_features), 1));

fprintf('SIMULATION TIME:\n');
fprintf('  Mean:   %.2f minutes\n', mean(all_time));
fprintf('  Total:  %.2f minutes\n', sum(all_time));

fprintf('\n========================================\n');
fprintf('VISUALIZATION COMPLETE!\n');
fprintf('========================================\n');
fprintf('Total Figures Created: 10\n');
fprintf('Files Saved (PNG): 10\n');
fprintf('Files Saved (FIG): 10\n');
fprintf('========================================\n');