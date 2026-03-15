clear;
clc;
close all

output = {'Results_1.mat','Results_2.mat','Results_3.mat','Results_4.mat','Results_5.mat'};

colors = [0 0 1;
          1 0 0;
          0 0 0;
          0 1 0;
          1 0 1];

lineStyles = {'--','-','-','-','-'};
markers    = {'o','s','d','p','v'};

%% ================= FIGURE 1 =================
fig1 = figure('Color','w','Position',[100 100 1000 600]);
hold on; box on; grid on;

%% ================= FIGURE 2 (ROC) =================
fig2 = figure('Color','w','Position',[150 150 1000 800]);
hold on; box on; grid minor;
plot([0 1],[0 1],'k--','LineWidth',2,'DisplayName','Random Classifier');

%% ================= LOOP =================
for i = 1:5
    
    load(output{i})
    
    y_best       = Result.experimental;
    output_final = Result.output;
    FPR          = Result.FPR;
    TPR          = Result.TPR;
    AUC          = Result.AUC;

    %% ---- FIGURE 1: Thickness ----
    figure(fig1)
    
    if i == 1
        plot(y_best, ...
            'ko-', ...
            'MarkerFaceColor','k', ...
            'LineWidth',1.5, ...
            'DisplayName','Experimental');
    end
    
    plot(output_final, ...
        'Color', colors(i,:), ...
        'LineStyle', lineStyles{i}, ...
        'Marker', markers{i}, ...
        'LineWidth', 1.5, ...
        'MarkerIndices', 1:10:length(output_final), ...
        'DisplayName', ['Sim ', num2str(i)]);
    
    
    %% ---- FIGURE 2: ROC ----
    figure(fig2)
    
    plot(FPR, TPR, ...
        'Color', colors(i,:), ...
        'LineStyle', lineStyles{i}, ...
        'LineWidth', 2, ...
        'DisplayName', ['Sim ', num2str(i), ...
        ' (AUC=', num2str(AUC,'%.3f'),')']);
end

%% ================= FINAL SETTINGS =================

% ---- Figure 1 settings ----
% figure(fig1)
% xlabel('Sample Index','FontSize',13,'FontWeight','bold');
% ylabel('Thickness (m)','FontSize',13,'FontWeight','bold');
% title('Thickness Prediction','FontSize',14,'FontWeight','bold');
% legend('Location','southoutside','Orientation','horizontal');
% set(gca,'FontSize',12,'LineWidth',1.2);
% 
% % ---- Figure 2 settings ----
% figure(fig2)
% xlabel('False Positive Rate','FontSize',14,'FontWeight','bold');
% ylabel('True Positive Rate','FontSize',14,'FontWeight','bold');
% title('ROC Curve','FontSize',16,'FontWeight','bold');
% legend('Location','southeast');
% set(gca,'FontSize',13,'LineWidth',1.5);
% axis square;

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
% %%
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
% %%
% figure
% plotNetworkArchitecture(ANN_final.net, bestFeatures);
% title('ANN Architecture');
% set(gca, 'visible', 'off')
% %% Figure 7: Pareto Front Visualization
% fig7 = figure('Position', [350, 150, 1400, 900]);
% set(fig7, 'Color', 'w');
% set(fig7, 'PaperPositionMode', 'auto');
% 
% if size(costs_F1, 1) >= 3
%     subplot(1,2,1)
%     scatter3(-costs_F1(1,:)*100, -costs_F1(2,:)*100, -costs_F1(3,:)*100, 150, ...
%         'filled', 'MarkerFaceColor', [0.3 0.6 0.9], 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
%     hold on;
%     scatter3(Acc_final*100, Rec_final*100, Prec_final*100, 400, 'p', ...
%         'filled', 'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', 'LineWidth', 2.5);
%     xlabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
%     ylabel('Recall (%)', 'FontSize', 13, 'FontWeight', 'bold');
%     zlabel('Precision (%)', 'FontSize', 13, 'FontWeight', 'bold');
%     title('3D Pareto Front', 'FontSize', 15, 'FontWeight', 'bold');
%     legend({'Pareto Solutions', 'Optimal Solution'}, 'Location', 'best', 'FontSize', 11);
%     grid on; box on;
%     set(gca, 'FontSize', 12, 'LineWidth', 1.5);
%     view(45, 30);
% 
%     subplot(1,2,2)
%     scatter(-costs_F1(1,:)*100, costs_F1(4,:), 150, 'filled', ...
%         'MarkerFaceColor', [0.9 0.3 0.3], 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
%     hold on;
%     scatter(Acc_final*100, MSE_final, 400, 'p', 'filled', ...
%         'MarkerFaceColor', 'b', 'MarkerEdgeColor', 'k', 'LineWidth', 2.5);
%     xlabel('Accuracy (%)', 'FontSize', 13, 'FontWeight', 'bold');
%     ylabel('MSE', 'FontSize', 13, 'FontWeight', 'bold');
%     title('Accuracy vs MSE Trade-off', 'FontSize', 15, 'FontWeight', 'bold');
%     legend({'Pareto Solutions', 'Optimal Solution'}, 'Location', 'best', 'FontSize', 11);
%     grid on; box on;
%     set(gca, 'FontSize', 12, 'LineWidth', 1.5);
% end
% sgtitle('Multi-Objective Optimization: Pareto Front Analysis', 'FontSize', 18, 'FontWeight', 'bold');
% end
%% Display Final Summary
% fprintf('\n');
% fprintf('=======================================================\n');
% fprintf('           OPTIMIZATION SUMMARY\n');
% fprintf('=======================================================\n');
% fprintf('Total Iterations:         %d\n', MaxIt);
% fprintf('Population Size:          %d\n', nPop);
% fprintf('Total Time:               %.2f minutes\n', Elapsed_time);
% fprintf('-------------------------------------------------------\n');
% fprintf('OPTIMAL SOLUTION:\n');
% fprintf('  Selected Features:      %s\n', mat2str(bestFeatures));
% fprintf('  Number of Features:     %d / %d\n', length(bestFeatures), VarMax);
% fprintf('  Accuracy:               %.2f%%\n', Acc_final*100);
% fprintf('  Recall (Sensitivity):   %.2f%%\n', Rec_final*100);
% fprintf('  Precision:              %.2f%%\n', Prec_final*100);
% fprintf('  Specificity:            %.2f%%\n', Specificity*100);
% fprintf('  F1-Score:               %.4f\n', F1_Score);
% fprintf('  AUC:                    %.4f\n', AUC);
% fprintf('  MSE:                    %.6f\n', MSE_final);
% fprintf('  R²:                     %.4f\n', R2_final);
% fprintf('=======================================================\n');
% 
% fprintf('\n=======================================================\n');
% fprintf('       HIGH-QUALITY FIGURES SAVED\n');
% fprintf('=======================================================\n');
% fprintf('✓ PNG files (600 DPI):          7 files\n');
% fprintf('✓ FIG files (editable):         7 files\n');
% fprintf('✓ PDF files (vector, 600 DPI):  7 files\n');
% fprintf('=======================================================\n');

% disp('All visualizations saved successfully in multiple formats!');
% disp(['Finised Result ',num2str(jj)]);





