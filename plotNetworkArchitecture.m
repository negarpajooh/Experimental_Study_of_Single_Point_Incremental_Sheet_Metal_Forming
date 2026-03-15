function plotNetworkArchitecture(net, selectedFeatures)
cla; axis off;

numInputs = length(selectedFeatures);
numHidden = net.layers{1}.size;

input_y = linspace(0.1, 0.9, numInputs);
hidden_y = linspace(0.2, 0.8, numHidden);
output_y = 0.5;

input_x = 0.2;
hidden_x = 0.5;
output_x = 0.8;

for i = 1:numInputs
    for j = 1:numHidden
        plot([input_x, hidden_x], [input_y(i), hidden_y(j)], 'k-', 'LineWidth', 0.5, 'Color', [0.7 0.7 0.7]);
        hold on;
    end
end

for j = 1:numHidden
    plot([hidden_x, output_x], [hidden_y(j), output_y], 'k-', 'LineWidth', 0.5, 'Color', [0.7 0.7 0.7]);
end

for i = 1:numInputs
    rectangle('Position', [input_x-0.03, input_y(i)-0.03, 0.06, 0.06], ...
        'Curvature', [1 1], 'FaceColor', [0.3 0.6 0.9], 'EdgeColor', 'k', 'LineWidth', 2);
    text(input_x-0.1, input_y(i), sprintf('F%d', selectedFeatures(i)), 'FontSize', 11, 'FontWeight', 'bold');
end

for j = 1:numHidden
    rectangle('Position', [hidden_x-0.03, hidden_y(j)-0.03, 0.06, 0.06], ...
        'Curvature', [1 1], 'FaceColor', [0.9 0.3 0.3], 'EdgeColor', 'k', 'LineWidth', 2);
    text(hidden_x, hidden_y(j), sprintf('H%d', j), 'FontSize', 10, 'FontWeight', 'bold', ...
        'HorizontalAlignment', 'center', 'Color', 'w');
end

rectangle('Position', [output_x-0.04, output_y-0.04, 0.08, 0.08], ...
    'Curvature', [1 1], 'FaceColor', [0.3 0.9 0.3], 'EdgeColor', 'k', 'LineWidth', 2);
text(output_x+0.12, output_y, 'Thickness', 'FontSize', 12, 'FontWeight', 'bold');

text(input_x, 0.05, 'Input Layer', 'FontSize', 13, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(hidden_x, 0.05, 'Hidden Layer', 'FontSize', 13, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');
text(output_x, 0.05, 'Output Layer', 'FontSize', 13, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

xlim([0, 1]);
ylim([0, 1]);
axis equal;
end