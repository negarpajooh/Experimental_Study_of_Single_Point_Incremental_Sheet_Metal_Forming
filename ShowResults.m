%% ========================================================
%%          COMPREHENSIVE VISUALIZATION SECTION
%% ========================================================
%%
% figure
% plot(y_best, 'ro-');
% hold on;
% plot(output_final, 'b*-');
% xlabel('Sample Index');
% ylabel('Thickness (m)');
% title('Thickness Prediction');
% legend('Exp', 'ANN');
% grid minor; box on;
%% Figure 1: Convergence History
% fig1 = figure('Position', [50, 50, 1400, 900]);
% set(fig1, 'Color', 'w');
% set(fig1, 'PaperPositionMode', 'auto');
% subplot(2,3,1)
% plot(1:MaxIt, iterationHistory.Accuracy*100, 'b-o', 'LineWidth', 2.5, 'MarkerSize', 8, 'MarkerFaceColor', 'b');
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Accuracy', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% subplot(2,3,2)
% plot(1:MaxIt, iterationHistory.Recall*100, 'r-s', 'LineWidth', 2.5, 'MarkerSize', 8, 'MarkerFaceColor', 'r');
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Recall (%)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Recall', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% subplot(2,3,3)
% plot(1:MaxIt, iterationHistory.Precision*100, 'g-^', 'LineWidth', 2.5, 'MarkerSize', 8, 'MarkerFaceColor', 'g');
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Precision (%)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Precision', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% subplot(2,3,4)
% semilogy(1:MaxIt, iterationHistory.MSE, 'm-d', 'LineWidth', 2.5, 'MarkerSize', 8, 'MarkerFaceColor', 'm');
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('MSE (log scale)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Mean Squared Error', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% subplot(2,3,5)
% plot(1:MaxIt, iterationHistory.NumFeatures, 'k-p', 'LineWidth', 2.5, 'MarkerSize', 10, 'MarkerFaceColor', 'k');
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Number of Features', 'FontSize', 13, 'FontWeight', 'bold');
% title('Feature Selection Evolution', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% ylim([0, VarMax+1]);
% subplot(2,3,6)
% yyaxis left
% plot(1:MaxIt, iterationHistory.Accuracy*100, 'b-o', 'LineWidth', 2.5, 'MarkerSize', 6);
% ylabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
% set(gca, 'YColor', 'b');
% yyaxis right
% plot(1:MaxIt, iterationHistory.MSE, 'r-s', 'LineWidth', 2.5, 'MarkerSize', 6);
% ylabel('MSE', 'FontSize', 13, 'FontWeight', 'bold');
% set(gca, 'YColor', 'r');
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% title('Multi-Objective Convergence', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% legend({'Accuracy', 'MSE'}, 'Location', 'best', 'FontSize', 11);
% sgtitle('NSGA-II Optimization Convergence History', 'FontSize', 18, 'FontWeight', 'bold');
% print(fig1, 'Fig1_Convergence_History', '-dpng', '-r600');
% saveas(fig1, 'Fig1_Convergence_History.fig');
% exportgraphics(fig1, 'Fig1_Convergence_History_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%% Figure 2: ROC Curve
% fig2 = figure('Position', [100, 100, 1000, 900]);
% set(fig2, 'Color', 'w');
% set(fig2, 'PaperPositionMode', 'auto');
% plot(FPR, TPR, 'b-', 'LineWidth', 4);
% hold on;
% plot([0 1], [0 1], 'r--', 'LineWidth', 3);
% xlabel('False Positive Rate (1-Specificity)', 'FontSize', 15, 'FontWeight', 'bold');
% ylabel('True Positive Rate (Sensitivity / Recall)', 'FontSize', 15, 'FontWeight', 'bold');
% title(['ROC Curve for Crack Detection - AUC = ' num2str(AUC, '%.4f')], 'FontSize', 17, 'FontWeight', 'bold');
% legend({'ROC Curve', 'Random Classifier'}, 'Location', 'southeast', 'FontSize', 13);
% grid minor; box on;
% set(gca, 'FontSize', 13, 'LineWidth', 1.5);
% axis square;
% text(0.6, 0.3, {['AUC = ' num2str(AUC, '%.4f')], ...
%                 ['Accuracy = ' num2str(Acc_final*100, '%.2f') '%'], ...
%                 ['Recall = ' num2str(Rec_final*100, '%.2f') '%'], ...
%                 ['Precision = ' num2str(Prec_final*100, '%.2f') '%']}, ...
%      'FontSize', 12, 'BackgroundColor', 'w', 'EdgeColor', 'k', 'LineWidth', 2);
% print(fig2, 'Fig2_ROC_Curve', '-dpng', '-r600');
% saveas(fig2, 'Fig2_ROC_Curve.fig');
% exportgraphics(fig2, 'Fig2_ROC_Curve_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%% Figure 3: Classical Confusion Matrix (Clean Version)
% fig3 = figure('Position', [150, 150, 1000, 900]);
% set(fig3, 'Color', 'w');
% set(fig3, 'PaperPositionMode', 'auto');
% set(fig3, 'Renderer', 'painters');
% 
% % Extract confusion matrix values
% TN = ConfMat(1,1);
% FP = ConfMat(1,2);
% FN = ConfMat(2,1);
% TP = ConfMat(2,2);
% total_samples = TN + FP + FN + TP;
% 
% % Calculate percentages
% TN_percent = (TN / total_samples) * 100;
% FP_percent = (FP / total_samples) * 100;
% FN_percent = (FN / total_samples) * 100;
% TP_percent = (TP / total_samples) * 100;
% 
% % Define colors (classical blue/pink scheme)
% blue_light = [0.7, 0.85, 0.95];   % Light blue
% blue_dark = [0.2, 0.5, 0.8];      % Dark blue
% pink_light = [1.0, 0.8, 0.85];    % Light pink
% pink_dark = [0.95, 0.4, 0.5];     % Dark pink
% 
% % Normalize values for color intensity
% max_val = max([TN, FP, FN, TP]);
% 
% % Calculate color intensities
% TN_intensity = TN / max_val;
% FP_intensity = FP / max_val;
% FN_intensity = FN / max_val;
% TP_intensity = TP / max_val;
% 
% % Interpolate colors
% TN_color = blue_light + (blue_dark - blue_light) * TN_intensity;
% TP_color = blue_light + (blue_dark - blue_light) * TP_intensity;
% FP_color = pink_light + (pink_dark - pink_light) * FP_intensity;
% FN_color = pink_light + (pink_dark - pink_light) * FN_intensity;
% 
% % Create axes
% ax = axes('Position', [0.15, 0.15, 0.7, 0.7]);
% hold on;
% 
% % Draw colored rectangles
% rectangle('Position', [0.5, 0.5, 1, 1], 'FaceColor', TN_color, 'EdgeColor', 'k', 'LineWidth', 3);
% rectangle('Position', [1.5, 0.5, 1, 1], 'FaceColor', FP_color, 'EdgeColor', 'k', 'LineWidth', 3);
% rectangle('Position', [0.5, 1.5, 1, 1], 'FaceColor', FN_color, 'EdgeColor', 'k', 'LineWidth', 3);
% rectangle('Position', [1.5, 1.5, 1, 1], 'FaceColor', TP_color, 'EdgeColor', 'k', 'LineWidth', 3);
% 
% % Add text with count and percentage only
% text(1, 1, sprintf('%d\n%.1f%%', TN, TN_percent), ...
%     'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
%     'FontSize', 24, 'Color', 'k');
% 
% text(2, 1, sprintf('%d\n%.1f%%', FP, FP_percent), ...
%     'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
%     'FontSize', 24, 'Color', 'k');
% 
% text(1, 2, sprintf('%d\n%.1f%%', FN, FN_percent), ...
%     'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
%     'FontSize', 24, 'Color', 'k');
% 
% text(2, 2, sprintf('%d\n%.1f%%', TP, TP_percent), ...
%     'HorizontalAlignment', 'center', 'VerticalAlignment', 'middle', ...
%     'FontSize', 24, 'Color', 'k');
% 
% % Set axis properties
% xlim([0.5, 2.5]);
% ylim([0.5, 2.5]);
% set(gca, 'XTick', [1, 2]);
% set(gca, 'YTick', [1, 2]);
% set(gca, 'XTickLabel', {'No Crack', 'Crack'});
% set(gca, 'YTickLabel', {'No Crack', 'Crack'});
% set(gca, 'YDir', 'reverse');
% set(gca, 'FontSize', 16, 'FontWeight', 'bold', 'LineWidth', 2);
% set(gca, 'XAxisLocation', 'bottom'); 
% 
% xlabel('Predicted Class');
% ylabel('True Class');
% title('Optimal Confusion Matrix', 'FontSize', 20, 'FontWeight', 'bold');
% 
% axis square;
% box on;
% % Save
% print(fig3, 'Fig3_ConfusionMatrix', '-dpng', '-r600');
% saveas(fig3, 'Fig3_ConfusionMatrix.fig');
%% Figure 4: Feature Selection Visualization
% fig4 = figure('Position', [200, 200, 1500, 1000]);
% set(fig4, 'Color', 'w');
% set(fig4, 'PaperPositionMode', 'auto');
% 
% subplot(2,2,1)
% all_features = [];
% for i = 1:length(F1_final)
%     all_features = [all_features, F1_final(i).Position];
% end
% feature_frequency = histcounts(all_features, 0.5:1:(VarMax+0.5));
% 
% bar(1:VarMax, feature_frequency, 'FaceColor', [0.3 0.6 0.9], 'EdgeColor', 'k', 'LineWidth', 1.5);
% xlabel('Feature Index', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Frequency in Pareto Front', 'FontSize', 13, 'FontWeight', 'bold');
% title('Feature Importance Across Pareto Solutions', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% subplot(2,2,2)
% features_binary = zeros(1, VarMax);
% features_binary(bestFeatures) = 1;
% 
% bar(1:VarMax, features_binary, 'FaceColor', [0.9 0.3 0.3], 'EdgeColor', 'k', 'LineWidth', 1.5);
% xlabel('Feature Index', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Selected (1) / Not Selected (0)', 'FontSize', 13, 'FontWeight', 'bold');
% title(['Optimal Feature Set (n = ' num2str(length(bestFeatures)) ')'], 'FontSize', 15, 'FontWeight', 'bold');
% ylim([-0.1, 1.2]);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% hold on;
% for i = 1:length(bestFeatures)
%     text(bestFeatures(i), 1.1, num2str(bestFeatures(i)), 'FontSize', 11, ...
%         'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', 'r');
% end
% 
% subplot(2,2,3)
% num_features_pareto = arrayfun(@(x) numel(x.Position), F1_final);
% accuracy_pareto = arrayfun(@(x) -x.Cost(1), F1_final);
% 
% scatter(num_features_pareto, accuracy_pareto*100, 150, 'filled', 'MarkerFaceColor', [0.2 0.8 0.2], ...
%     'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
% hold on;
% scatter(length(bestFeatures), Acc_final*100, 300, 'p', 'filled', ...
%     'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 2);
% xlabel('Number of Features', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Feature Count vs Accuracy (Pareto Front)', 'FontSize', 15, 'FontWeight', 'bold');
% legend({'Pareto Solutions', 'Optimal Solution'}, 'Location', 'best', 'FontSize', 11);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% subplot(2,2,4)
% feature_matrix = zeros(MaxIt, VarMax);
% for it = 1:MaxIt
%     feat = bestSolutions(it).Features;
%     feature_matrix(it, feat) = 1;
% end
% 
% imagesc(feature_matrix');
% colormap([1 1 1; 0.2 0.4 0.8]);
% xlabel('Iteration', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Feature Index', 'FontSize', 13, 'FontWeight', 'bold');
% title('Feature Selection Evolution', 'FontSize', 15, 'FontWeight', 'bold');
% colorbar('Ticks', [0.25, 0.75], 'TickLabels', {'Not Selected', 'Selected'});
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% sgtitle('Optimal Feature Selection Analysis', 'FontSize', 18, 'FontWeight', 'bold');
% 
% % Save with high resolution
% print(fig4, 'Fig4_Feature_Selection', '-dpng', '-r600');
% saveas(fig4, 'Fig4_Feature_Selection.fig');
% exportgraphics(fig4, 'Fig4_Feature_Selection_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%% figure 6
% figure
% num_features_pareto = arrayfun(@(x) numel(x.Position), F1_final);
% accuracy_pareto = arrayfun(@(x) -x.Cost(1), F1_final);
% scatter(num_features_pareto, accuracy_pareto*100, 150,'ro', 'filled')%, 'filled', 'MarkerFaceColor', [0.2 0.8 0.2], ...
%     %'MarkerEdgeColor', 'k', 'LineWidth', 0.5);
% hold on;
% scatter(length(bestFeatures), Acc_final*100, 300,'bs', 'LineWidth', 2)%, 'p', 'filled', ...
%     %'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 2);
% xlabel('Number of Features')%, 'FontSize', 10, 'FontWeight', 'bold');
% ylabel('Accuracy (%)')%, 'FontSize', 10, 'FontWeight', 'bold');
% title('Feature Usage')%, 'FontSize', 10, 'FontWeight', 'bold');
% legend({'Pareto Solutions', 'Optimal Solution'})%, 'Location', 'best', 'FontSize', 11);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
%% Figure 5: Prediction Performance
% fig5 = figure('Position', [250, 50, 1500, 1000]);
% set(fig5, 'Color', 'w');
% set(fig5, 'PaperPositionMode', 'auto');
% 
% subplot(2,3,1)
% plot(y_best, 'ro-', 'LineWidth', 2.5, 'MarkerSize', 8, 'MarkerFaceColor', 'r', 'DisplayName', 'Experimental');
% hold on;
% plot(output_final, 'b*-', 'LineWidth', 2.5, 'MarkerSize', 8, 'DisplayName', 'ANN Prediction');
% xlabel('Sample Index', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Thickness (mm)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Thickness Prediction vs Experimental', 'FontSize', 15, 'FontWeight', 'bold');
% legend('Location', 'best', 'FontSize', 11);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% subplot(2,3,2)
% scatter(y_best, output_final, 100, 'filled', 'MarkerFaceColor', [0.3 0.6 0.9], ...
%     'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
% hold on;
% plot([min(y_best), max(y_best)], [min(y_best), max(y_best)], 'r--', 'LineWidth', 3);
% xlabel('Experimental Thickness (mm)', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Predicted Thickness (mm)', 'FontSize', 13, 'FontWeight', 'bold');
% title(['Prediction Scatter Plot (R² = ' num2str(R2_final, '%.4f') ')'], 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% axis equal; axis tight;
% 
% subplot(2,3,3)
% residuals = y_best - output_final;
% stem(residuals, 'LineWidth', 2.5, 'MarkerSize', 8, 'Color', [0.8 0.2 0.2], ...
%     'MarkerFaceColor', [0.8 0.2 0.2]);
% hold on;
% yline(0, 'k--', 'LineWidth', 2.5);
% xlabel('Sample Index', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Residual (mm)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Prediction Residuals', 'FontSize', 15, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% subplot(2,3,4)
% histogram(residuals, 20, 'Normalization', 'pdf', 'FaceColor', [0.3 0.7 0.3], ...
%     'EdgeColor', 'k', 'LineWidth', 1.5);
% hold on;
% pd = fitdist(residuals', 'Normal');
% x_vals = linspace(min(residuals), max(residuals), 100);
% y_vals = pdf(pd, x_vals);
% plot(x_vals, y_vals, 'r-', 'LineWidth', 3.5);
% xlabel('Residual (mm)', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Probability Density', 'FontSize', 13, 'FontWeight', 'bold');
% title(['Residual Distribution (μ=' num2str(mean(residuals), '%.2e') ', σ=' num2str(std(residuals), '%.2e') ')'], ...
%     'FontSize', 15, 'FontWeight', 'bold');
% legend({'Residuals', 'Normal Fit'}, 'Location', 'best', 'FontSize', 11);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% subplot(2,3,5)
% qqplot(residuals);
% title('Q-Q Plot (Normality Check)', 'FontSize', 15, 'FontWeight', 'bold');
% xlabel('Theoretical Quantiles', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Sample Quantiles', 'FontSize', 13, 'FontWeight', 'bold');
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% subplot(2,3,6)
% metrics_names = {'Accuracy', 'Recall', 'Precision', 'Specificity', 'F1-Score'};
% metrics_values = [Acc_final, Rec_final, Prec_final, Specificity, F1_Score] * 100;
% 
% bar_handle = bar(metrics_values, 'FaceColor', 'flat', 'EdgeColor', 'k', 'LineWidth', 1.5);
% bar_handle.CData = [0.2 0.6 0.9; 0.9 0.3 0.3; 0.3 0.9 0.3; 0.9 0.9 0.3; 0.6 0.3 0.9];
% set(gca, 'XTickLabel', metrics_names, 'XTickLabelRotation', 45);
% ylabel('Percentage (%)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Classification Performance Metrics', 'FontSize', 15, 'FontWeight', 'bold');
% ylim([0, 105]);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% for i = 1:length(metrics_values)
%     text(i, metrics_values(i)+2, sprintf('%.2f%%', metrics_values(i)), ...
%         'HorizontalAlignment', 'center', 'FontSize', 11, 'FontWeight', 'bold');
% end
% 
% sgtitle('Optimal ANN Model Performance Analysis', 'FontSize', 18, 'FontWeight', 'bold');
% 
% % Save with high resolution
% print(fig5, 'Fig5_Prediction_Performance', '-dpng', '-r600');
% saveas(fig5, 'Fig5_Prediction_Performance.fig');
% exportgraphics(fig5, 'Fig5_Prediction_Performance_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%%
% figure
% metrics_names = {'Accuracy', 'Recall', 'Precision'};
% metrics_values = [Acc_final, Rec_final, Prec_final] * 100;
% bar_handle = bar(metrics_values,'FaceColor', 'flat', 'EdgeColor', 'k', 'LineWidth', 1.5);
% set(gca, 'XTickLabel', metrics_names, 'XTickLabelRotation', 45);
% ylabel('Percentage (%)', 'FontSize', 13, 'FontWeight', 'bold');
% title('Classification Performance Metrics', 'FontSize', 15, 'FontWeight', 'bold');
% ylim([0, 105]);
% grid minor; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% print(fig5, 'Fig5_Prediction_Performance', '-dpng', '-r600');
% saveas(fig5, 'Fig5_Prediction_Performance.fig');
% exportgraphics(fig5, 'Fig5_Prediction_Performance_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%% Figure 6: ANN Architecture and Mathematical Model
% fig6 = figure('Position', [300, 100, 1500, 1000]);
% set(fig6, 'Color', 'w');
% set(fig6, 'PaperPositionMode', 'auto');
% 
% subplot(2,2,1)
% plotNetworkArchitecture(ANN_final.net, bestFeatures);
% title('ANN Architecture', 'FontSize', 15, 'FontWeight', 'bold');
% 
% subplot(2,2,2)
% equation_text = annEquation.fullEquation;
% axis off;
% text(0.1, 0.9, 'ANN Mathematical Model:', 'FontSize', 15, 'FontWeight', 'bold');
% for i = 1:min(length(equation_text), 6)
%     text(0.1, 0.9-0.12*i, equation_text{i}, 'FontSize', 10, 'Interpreter', 'none');
% end
% title('ANN Equation Structure', 'FontSize', 15, 'FontWeight', 'bold');
% 
% subplot(2,2,3)
% weights = ANN_final.net.IW{1};
% imagesc(abs(weights));
% colorbar;
% colormap(jet);
% xlabel('Input Feature Index', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Hidden Neuron Index', 'FontSize', 13, 'FontWeight', 'bold');
% title('Input-to-Hidden Layer Weights', 'FontSize', 15, 'FontWeight', 'bold');
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% 
% feature_labels = arrayfun(@(x) ['F' num2str(x)], bestFeatures, 'UniformOutput', false);
% set(gca, 'XTick', 1:length(bestFeatures), 'XTickLabel', feature_labels);
% 
% subplot(2,2,4)
% biases_hidden = ANN_final.net.b{1};
% biases_output = ANN_final.net.b{2};
% 
% stem(1:length(biases_hidden), biases_hidden, 'filled', 'LineWidth', 2.5, ...
%     'MarkerSize', 10, 'Color', [0.3 0.6 0.9], 'MarkerFaceColor', [0.3 0.6 0.9]);
% hold on;
% plot([0, length(biases_hidden)+1], [biases_output, biases_output], 'r--', 'LineWidth', 3);
% xlabel('Hidden Neuron Index', 'FontSize', 13, 'FontWeight', 'bold');
% ylabel('Bias Value', 'FontSize', 13, 'FontWeight', 'bold');
% title('Network Biases', 'FontSize', 15, 'FontWeight', 'bold');
% legend({'Hidden Layer Biases', 'Output Layer Bias'}, 'Location', 'best', 'FontSize', 11);
% grid on; box on;
% set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% sgtitle('ANN Architecture and Mathematical Representation', 'FontSize', 18, 'FontWeight', 'bold');
% % Save with high resolution
% print(fig6, 'Fig6_ANN_Architecture', '-dpng', '-r600');
% saveas(fig6, 'Fig6_ANN_Architecture.fig');
% exportgraphics(fig6, 'Fig6_ANN_Architecture_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%%
% figure
% plotNetworkArchitecture(ANN_final.net, bestFeatures);
% title('ANN Architecture');
% set(gca, 'visible', 'off')
%% Figure 7: Pareto Front Visualization
fig7 = figure('Position', [350, 150, 1400, 900]);
set(fig7, 'Color', 'w');
set(fig7, 'PaperPositionMode', 'auto');

if size(costs_F1, 1) >= 3
    subplot(1,2,1)
    scatter3(-costs_F1(1,:)*100, -costs_F1(2,:)*100, -costs_F1(3,:)*100, 150, ...
        'filled', 'MarkerFaceColor', [0.3 0.6 0.9], 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
    hold on;
    scatter3(Acc_final*100, Rec_final*100, Prec_final*100, 400, 'p', ...
        'filled', 'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 2.5);
    xlabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
    ylabel('Recall (%)', 'FontSize', 13, 'FontWeight', 'bold');
    zlabel('Precision (%)', 'FontSize', 13, 'FontWeight', 'bold');
    title('3D Pareto Front', 'FontSize', 15, 'FontWeight', 'bold');
    legend({'Pareto Solutions', 'Optimal Solution'}, 'Location', 'best', 'FontSize', 11);
    grid on; box on;
    set(gca, 'FontSize', 12, 'LineWidth', 1.5);
    view(45, 30);
    
    subplot(1,2,2)
    scatter(-costs_F1(1,:)*100, costs_F1(4,:), 150, 'filled', ...
        'MarkerFaceColor', [0.9 0.3 0.3], 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
    hold on;
    scatter(Acc_final*100, MSE_final, 400, 'p', 'filled', ...
        'MarkerFaceColor', 'b', 'MarkerEdgeColor', 'k', 'LineWidth', 2.5);
    xlabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
    ylabel('MSE', 'FontSize', 13, 'FontWeight', 'bold');
    title('Accuracy vs MSE Trade-off', 'FontSize', 15, 'FontWeight', 'bold');
    legend({'Pareto Solutions', 'Optimal Solution'}, 'Location', 'best', 'FontSize', 11);
    grid on; box on;
    set(gca, 'FontSize', 12, 'LineWidth', 1.5);
end

sgtitle('Multi-Objective Optimization: Pareto Front Analysis', 'FontSize', 18, 'FontWeight', 'bold');

% Save with high resolution
print(fig7, 'Fig7_Pareto_Front', '-dpng', '-r600');
saveas(fig7, 'Fig7_Pareto_Front.fig');
exportgraphics(fig7, 'Fig7_Pareto_Front_HQ.pdf', 'ContentType', 'vector', 'Resolution', 600);
%% Display Final Summary
fprintf('\n');
fprintf('=======================================================\n');
fprintf('           OPTIMIZATION SUMMARY\n');
fprintf('=======================================================\n');
fprintf('Total Iterations:         %d\n', MaxIt);
fprintf('Population Size:          %d\n', nPop);
fprintf('Total Time:               %.2f minutes\n', Elapsed_time);
fprintf('-------------------------------------------------------\n');
fprintf('OPTIMAL SOLUTION:\n');
fprintf('  Selected Features:      %s\n', mat2str(bestFeatures));
fprintf('  Number of Features:     %d / %d\n', length(bestFeatures), VarMax);
fprintf('  Accuracy:               %.2f%%\n', Acc_final*100);
fprintf('  Recall (Sensitivity):   %.2f%%\n', Rec_final*100);
fprintf('  Precision:              %.2f%%\n', Prec_final*100);
fprintf('  Specificity:            %.2f%%\n', Specificity*100);
fprintf('  F1-Score:               %.4f\n', F1_Score);
fprintf('  AUC:                    %.4f\n', AUC);
fprintf('  MSE:                    %.6f\n', MSE_final);
fprintf('  R²:                     %.4f\n', R2_final);
fprintf('=======================================================\n');

fprintf('\n=======================================================\n');
fprintf('       HIGH-QUALITY FIGURES SAVED\n');
fprintf('=======================================================\n');
fprintf('✓ PNG files (600 DPI):          7 files\n');
fprintf('✓ FIG files (editable):         7 files\n');
fprintf('✓ PDF files (vector, 600 DPI):  7 files\n');
fprintf('=======================================================\n');

disp('All visualizations saved successfully in multiple formats!');






