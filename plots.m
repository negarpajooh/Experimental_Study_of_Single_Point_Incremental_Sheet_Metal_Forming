clear;
clc;
close all

output = {'Results_1.mat','Results_2.mat','Results_3.mat','Results_4.mat','Results_5.mat'};

colors = [0 0 1;
          1 0 0;
          0 0 0;
          0 1 0;
          1 0 1];

lineStyles = {'-','-','-','-','-'};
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

    %% Store LAST model results for later plots
    if i == 5
        ConfMat     = Result.ConfusionMatrix;
        Acc_final   = Result.accuracy;
        Rec_final   = Result.recall;
        Prec_final  = Result.precision;
        MSE_final   = Result.mse;
        costs_F1    = Result.costs_F1;
        bestFeatures= Result.feature;
        ANN_net     = Result.ANN;
    end

    %% ---- FIGURE 1 ----
    figure(fig1)
    
    if i == 1
        plot(y_best,'ko-','MarkerFaceColor','k',...
            'LineWidth',1.5,'DisplayName','Experimental');
    end
    
    plot(output_final,...
        'Color',colors(i,:),...
        'LineStyle',lineStyles{i},...
        'Marker',markers{i},...
        'LineWidth',1.5,...
        'MarkerIndices',1:10:length(output_final),...
        'DisplayName',['Sim ',num2str(i)]);
    
    %% ---- FIGURE 2 ----
    figure(fig2)
    
    plot(FPR,TPR,...
        'Color',colors(i,:),...
        'LineWidth',2,...
        'DisplayName',['Sim ',num2str(i),...
        ' (AUC=',num2str(AUC,'%.3f'),')']);
end

%% ================= FINAL SETTINGS =================

figure(fig1)
xlabel('Sample Index','FontWeight','bold');
ylabel('Thickness (m)','FontWeight','bold');
title('Thickness Prediction','FontWeight','bold');
legend('Location','southoutside','Orientation','horizontal');
set(gca,'FontSize',12,'LineWidth',1.2);

figure(fig2)
xlabel('False Positive Rate','FontWeight','bold');
ylabel('True Positive Rate','FontWeight','bold');
title('ROC Curve','FontWeight','bold');
legend('Location','southeast');
axis square
set(gca,'FontSize',12,'LineWidth',1.2);

%% ================= FIGURE 3: Confusion Matrix =================

TN = ConfMat(1,1); FP = ConfMat(1,2);
FN = ConfMat(2,1); TP = ConfMat(2,2);

fig3 = figure('Color','w','Position',[200 200 800 800]);
imagesc([TN FP; FN TP])
colormap(parula)
colorbar
text(1,1,num2str(TN),'HorizontalAlignment','center','FontSize',20,'Color','w');
text(2,1,num2str(FP),'HorizontalAlignment','center','FontSize',20,'Color','w');
text(1,2,num2str(FN),'HorizontalAlignment','center','FontSize',20,'Color','w');
text(2,2,num2str(TP),'HorizontalAlignment','center','FontSize',20,'Color','w');
set(gca,'XTick',[1 2],'YTick',[1 2],...
    'XTickLabel',{'No Crack','Crack'},...
    'YTickLabel',{'No Crack','Crack'},...
    'FontSize',14,'LineWidth',1.5);
xlabel('Predicted'); ylabel('True');
title('Confusion Matrix','FontWeight','bold');
axis square

%% ================= FIGURE 4: Metrics =================
figure('Color','w')
bar([Acc_final Rec_final Prec_final]*100)
set(gca,'XTickLabel',{'Accuracy','Recall','Precision'},...
    'FontSize',12,'LineWidth',1.2);
ylabel('Percentage (%)','FontWeight','bold');
title('Classification Performance');
ylim([0 100])
grid on

%% ================= FIGURE 5: ANN Architecture =================
figure('Color','w')
plotNetworkArchitecture(ANN_net, bestFeatures);
title('ANN Architecture');
axis off

%% ================= FIGURE 6: Pareto Front =================
if size(costs_F1,1) >= 3
    figure('Color','w','Position',[300 200 1200 600])

    subplot(1,2,1)
    scatter3(-costs_F1(1,:)*100,...
             -costs_F1(2,:)*100,...
             -costs_F1(3,:)*100,80,'filled')
    xlabel('Accuracy (%)')
    ylabel('Recall (%)')
    zlabel('Precision (%)')
    title('3D Pareto Front')
    grid on
    view(45,30)

    subplot(1,2,2)
    scatter(-costs_F1(1,:)*100,...
             costs_F1(4,:),80,'filled')
    xlabel('Accuracy (%)')
    ylabel('MSE')
    title('Accuracy vs MSE')
    grid on
end
