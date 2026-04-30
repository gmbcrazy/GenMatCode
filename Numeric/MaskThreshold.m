function newMask=MaskThreshold(mask, threshold)
% Assuming you have a binary mask image stored in 'mask'
% 'mask' is the binary mask with objects identified

% Label the connected components in the binary mask
labeledMask = bwlabel(mask);

% Measure the properties of each connected component
objectProps = regionprops(labeledMask, 'Area');

% Initialize a new mask to keep only large objects
newMask = false(size(mask));

% Loop through each object and keep only those with Area >= 10
for i = 1:length(objectProps)
    if objectProps(i).Area >= threshold
        % Add the object to the new mask
        newMask = newMask | (labeledMask == i);
    end
end

% Display the improved mask
% figure;
% imshow(newMask);
% title('Improved Mask with Objects >= 10 Pixels');
