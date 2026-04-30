function output=FindKeywords(filePtr,Keywords)
% This function searches for specific keywords in a file and returns the first line containing the keyword.

% Initialize output to -1, indicating no match found initially
output=-1;

% Loop through the file until the end is reached
while (feof(filePtr) ~= 1)
    % Read a line from the file
    junk=fgetl(filePtr);	% this will make the function execute much faster but should be optional
    
    % Check if the line contains the specified keyword
    if strfind(junk,Keywords)
        % If the keyword is found, store the line in the output and break out of the loop
        output=junk;
        break
    end
end


