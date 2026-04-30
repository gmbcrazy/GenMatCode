function gscatterLU(data1,data2,group,colorMat,Marker,MarkerSize,varargin)
% gscatterLU  Lightweight grouped scatter plot with NaN-group support.
%
%   gscatterLU(data1, data2, group, colorMat, Marker, MarkerSize)
%   gscatterLU(data1, data2, group, colorMat, Marker, MarkerSize, ...)
%       % extra args in varargin are passed to scatter (e.g. 'filled')
%
% INPUTS:
%   group : numeric, categorical, or cellstr.
%           If an element is NaN (numeric) or empty string (cellstr),
%           it is plotted in gray.
%
% NOTES:
%   - NaN group values are plotted AFTER all defined groups.
%   - Gray used for NaN group: [0.8 0.8 0.8]

% ---------- determine group set (excluding NaNs/missing) ----------
if iscell(group)
    % For cell arrays, treat '' as "NaN-like"
    isMissing = cellfun(@(x) isempty(x) || (ischar(x) && strcmp(x,'')), group);
    GroupM    = unique(group(~isMissing));
else
    % Numeric / categorical: use isnan
    GroupM    = unique(group(~isnan(group)));
end

% ---------- indices of NaN / missing group ----------
if iscell(group)
    nanInd = find(cellfun(@(x) isempty(x) || (ischar(x) && strcmp(x,'')), group));
else
    nanInd = find(isnan(group));
end

hold on;
nColors = size(colorMat,1);

% ---------- plot each non-NaN group ----------
for i = 1:length(GroupM)

    % indices for this group
    if iscell(group)
        Ind = find(strcmp(group, GroupM{i}));
    else
        Ind = find(group == GroupM(i));
    end
    if isempty(Ind), continue; end

    % color index: clamp if more groups than colors
    cIdx = min(i, nColors);

    scatter(data1(Ind), data2(Ind), MarkerSize, colorMat(cIdx,:), Marker, varargin{:});
    % scatter(data1(Ind), data2(Ind), MarkerSize, colorMat(cIdx,:), Marker);
    
end

% ---------- plot NaN / missing group in gray ----------
if ~isempty(nanInd)
    grayColor = [0.8 0.8 0.8];
    scatter(data1(nanInd), data2(nanInd), ...
            MarkerSize, grayColor, Marker, varargin{:});
end

hold off;

end
