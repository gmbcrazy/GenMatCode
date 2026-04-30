function updateTable(FileName, NewTable)
    % Check if the file exists
    if isfile(FileName)
        % File exists, so read the existing table
        existingTable = readtable(FileName);
        % existingTable=convertToStrings(existingTable);
        
        % Concatenate the existing table with the new table
        updatedTable = [existingTable; NewTable];
        
        % Write the updated table back to the file
        writetable(updatedTable, FileName);
    else
        % File does not exist, write the new table
        writetable(NewTable, FileName);
    end
end
