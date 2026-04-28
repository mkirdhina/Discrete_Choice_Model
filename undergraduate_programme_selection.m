clc;
clear;

% =============
% PROGRAM
% =============
program = {
          "Pure Sciences"
          "Applied Sciences"
          "Engineering"
          "Accounting"
          "Management"
          "Arts"
          };
% ===================
% user input
% ===================
W = [];
X = [];

while true
  disp(" ");
  disp("=== PROGRAMME CHOICE SYSTEM ===");
  disp("1. Enter weights");
  disp("2. Enter factor values");
  disp("3. Run model");
  disp("4. Exit.");

  choice = input("Choose option: ");

  % ====== WEIGHT =======
  if choice == 1

    promptW = {
     "Interest weight: "
      "Exam weight: "
      "Career weight: "
      "Location weight: "
      "Fees weight: "
      "Explore weight: "
    };

    answerW = inputdlg(promptW,"Enter weights (sum = 1)", [1 50], ...
            {"0.3","0.2","0.25","0.1","0.1","0.05"});

    if isempty(answerW)
      continue;
    end

    W = str2double(answerW);
    totalW = sum(W);

    if abs(totalW -1) > 0.0001
      warndlg(sprintf("Weights must sum to 1!\n Current sum = %.4f", totalW), "Warning!");
      W =[]; % reset
    else
      msgbox("Weights accepted!", "Success");
    end

  % ===== FACTOR VALUES =======
  elseif choice == 2

    X = zeros(6,6);
    for i = 1:6

      promptX = {
        "Interest: "
        "Exam: "
        "Career: "
        "Location: "
        "Fees: "
        "Explore: "
      };

      valid = false;
      while ~valid
      ansX = inputdlg(promptX, ...
             ["Enter values: " program{i}], [1 50], ...
             {"3","3","3","3","3","3"});

      if isempty(ansX)
        return;
    end

     values = str2double(ansX);

    % check: all numbers & within range
    if all(~isnan(values)) && all(values >= 1 & values <= 5)
        valid = true;
        X(i,:) = values;
    else
        warndlg("All values must be numbers between 1 and 5!", "Invalid Input");
    end
  end
end
msgbox("All programme data entered successfully!", "Done");

  % ======= RUN MODEL ========
  elseif choice == 3

    if isempty(W) || isempty(X)
      msgbox("Please enter weights and factors values first!");
    else
      % ======= UTILITY ==========
      U = zeros(6,1);

      for i = 1:6
        U(i) = ...
          W(1)*X(i,1) + ...
          W(2)*X(i,2) + ...
          W(3)*X(i,3) + ...
          W(4)*X(i,4) + ...
          W(5)*X(i,5) + ...
          W(6)*X(i,6);
      end

      % mnl
      expU = exp(U);
      P = expU / sum(expU);

      msg = sprintf("Utility Values:\n");

  for i = 1:6
    msg = sprintf("%s%s: %.2f\n", msg, program{i}, U(i));
  end

  msg = sprintf("%s\nProbabilities:\n", msg);

  for i = 1:6
    msg = sprintf("%s%s: %.4f\n", msg, program{i}, P(i));
  end

  msgbox(msg, "Model Results");
  % ====================
  % plot
  % ====================
    figure;
    bar(P)
    title("Programme Selection ", "FontSize", 18)
    ylabel("Probability","FontSize", 14)
    set(gca, "xticklabel", program, "FontSize", 12)
    xtickangle(45)

    % labels on bars
    for i = 1:6
      text(i, P(i), sprintf('%.2f', P(i)), ...
         "HorizontalAlignment", "center", ...
          "VerticalAlignment", "bottom", ...
          "FontSize", 12);
    end
  end

    elseif choice == 4
    break;
  end
end
