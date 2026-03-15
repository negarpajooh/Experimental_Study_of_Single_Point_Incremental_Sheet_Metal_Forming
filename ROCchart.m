function [Accuracy, Recall, Precision] = ROCchart(y, output)
y_vec = y(:);
output_vec = output(:);

valid_idx = ~isnan(y_vec) & ~isnan(output_vec) & ~isinf(y_vec) & ~isinf(output_vec);
y_vec = y_vec(valid_idx);
output_vec = output_vec(valid_idx);

if length(y_vec) < 2
    Accuracy = 0;
    Recall = 0;
    Precision = 0;
    return;
end

threshold = 0.001;
experimental = double(y_vec < threshold);
predicted = double(output_vec < threshold);

tp = sum((experimental == 1) & (predicted == 1));
tn = sum((experimental == 0) & (predicted == 0));
fp = sum((experimental == 0) & (predicted == 1));
fn = sum((experimental == 1) & (predicted == 0));

epsilon = 1e-10;

Accuracy = (tp + tn) / (tp + tn + fp + fn + epsilon);
Recall = tp / (tp + fn + epsilon);
Precision = tp / (tp + fp + epsilon);

if isnan(Accuracy) || isinf(Accuracy)
    Accuracy = 0;
end
if isnan(Recall) || isinf(Recall)
    Recall = 0;
end
if isnan(Precision) || isinf(Precision)
    Precision = 0;
end
end
