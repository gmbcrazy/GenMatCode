function Data=AmpNormalizeCol(Data,varargin)

%% AmpNormalize - Normalize Data by Amplitude
%   Data = AmpNormalize(Data)
%   Data = AmpNormalize(Data, prcTh)
%   Data = AmpNormalize(Data, prcTh, NanVec)
%
% Input:
%   - Data: Input data to be normalized.
%   - varargin{1}: Percentile threshold for defining low and high limits for amplitude.
%   - varargin{2}: Optional, NanVec controls NaN replacement. NanVec(1)=1 sets values below lower limit to NaN,
%                  NanVec(2)=1 sets values above higher limit to NaN. Default is [0 0].
%
% Output:
%   - Data: Normalized data.
%
% Example Usage:
%   1. Data = AmpNormalize(Data)
%   2. Data = AmpNormalize(Data, [10 90])
%   3. Data = AmpNormalize(Data, [10 90], [1 0])
if nargin==1
   % LowT=nanmin(Data(:));
   % HighT=nanmax(Data(:));
   prcTh=[0 100];
   NanVec=[0 0];
elseif nargin==2
   prcTh=varargin{1};
   % temp=prctile(Data(:),prcTh);

   % LowT=temp(1);
   % HighT=temp(2);
   NanVec=[0 0];

elseif nargin==3
   prcTh=varargin{1};
   NanVec=varargin{2};

   % temp=prctile(Data(:),prcTh);

   % LowT=temp(1);
   % HighT=temp(2);
else

end
for iCol=1:size(Data,2)
    Data(:,iCol)=AmpNormalize(Data(:,iCol),prcTh,NanVec);
end