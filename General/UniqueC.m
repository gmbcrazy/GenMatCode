function tabulation = UniqueC(InputData,CountThreshold)
    %% Get unique member from Input Data, counts and propotion
    % Use the tabulate function
    tabulation = tabulate(InputData);
    
    % Filter out rows where the count is zero
    tabulation = tabulation(tabulation(:, 2) > CountThreshold, :);
    
    % Display the results
    % disp('Element   Count');
    % for i = 1:size(tabulation, 1)
    %     fprintf('%d         %d\n', tabulation(i, 1), tabulation(i, 2));
    % end
    
    % Return only the counts if needed
    % counts = tabulation(:, 2);
end
