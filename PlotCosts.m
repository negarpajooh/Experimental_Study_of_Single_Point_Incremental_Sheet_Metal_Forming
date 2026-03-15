function PlotCosts(pop)
Costs = [pop.Cost];

if size(Costs, 1) >= 3
    plot3(-Costs(1,:)*100, -Costs(2,:)*100, -Costs(3,:)*100, 'r*', 'MarkerSize', 8, 'LineWidth', 1.5);
    xlabel('Accuracy (%)', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Recall (%)', 'FontSize', 11, 'FontWeight', 'bold');
    zlabel('Precision (%)', 'FontSize', 11, 'FontWeight', 'bold');
    grid on;
    title('Pareto Front Evolution', 'FontSize', 12, 'FontWeight', 'bold');
    view(45, 30);
elseif size(Costs, 1) == 2
    plot(-Costs(1,:)*100, -Costs(2,:)*100, 'r*', 'MarkerSize', 8, 'LineWidth', 1.5);
    xlabel('Accuracy (%)', 'FontSize', 11, 'FontWeight', 'bold');
    ylabel('Recall (%)', 'FontSize', 11, 'FontWeight', 'bold');
    grid on;
    title('Pareto Front Evolution', 'FontSize', 12, 'FontWeight', 'bold');
end

drawnow;
end