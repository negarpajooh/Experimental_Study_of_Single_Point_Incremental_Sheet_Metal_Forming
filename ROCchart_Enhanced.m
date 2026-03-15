function [Accuracy, Recall, Precision, TPR, FPR, AUC, ConfMat] = ROCchart_Enhanced(y, output)
y_vec = y(:);
output_vec = output(:);

valid_idx = ~isnan(y_vec) & ~isnan(output_vec) & ~isinf(y_vec) & ~isinf(output_vec);
y_vec = y_vec(valid_idx);
output_vec = output_vec(valid_idx);

if length(y_vec) < 2
    Accuracy = 0; Recall = 0; Precision = 0;
    TPR = 0; FPR = 0; AUC = 0;
    ConfMat = zeros(2,2);
    return;
end

threshold = 0.001;
true_labels = double(y_vec < threshold);
scores = -output_vec;

try
    [FPR, TPR, ~, AUC] = perfcurve(true_labels, scores, 1);
catch
    predicted = double(output_vec < threshold);
    
    tp = sum((true_labels == 1) & (predicted == 1));
    tn = sum((true_labels == 0) & (predicted == 0));
    fp = sum((true_labels == 0) & (predicted == 1));
    fn = sum((true_labels == 1) & (predicted == 0));
    
    epsilon = 1e-10;
    TPR = tp / (tp + fn + epsilon);
    FPR = fp / (fp + tn + epsilon);
    AUC = 0.5;
end

predicted = double(output_vec < threshold);

tp = sum((true_labels == 1) & (predicted == 1));
tn = sum((true_labels == 0) & (predicted == 0));
fp = sum((true_labels == 0) & (predicted == 1));
fn = sum((true_labels == 1) & (predicted == 0));

ConfMat = [tn, fp; fn, tp];

epsilon = 1e-10;
Accuracy = (tp + tn) / (tp + tn + fp + fn + epsilon);
Recall = tp / (tp + fn + epsilon);
Precision = tp / (tp + fp + epsilon);

Accuracy(isnan(Accuracy) | isinf(Accuracy)) = 0;
Recall(isnan(Recall) | isinf(Recall)) = 0;
Precision(isnan(Precision) | isinf(Precision)) = 0;
end
