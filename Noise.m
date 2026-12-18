a=imread('WorldFrame2.jpg');
b=imresize(a,0.9);

I = rgb2lab(b);
channel1Min = 25.785;
channel1Max = 50.393;

% Define thresholds for channel 2 based on histogram settings
channel2Min = 21.095;
channel2Max = 78.274;

% Define thresholds for channel 3 based on histogram settings
channel3Min = 7.266;
channel3Max = 25.450;

% Create mask based on chosen histogram thresholds
sliderBW = (I(:,:,1) >= channel1Min ) & (I(:,:,1) <= channel1Max) & ...
    (I(:,:,2) >= channel2Min ) & (I(:,:,2) <= channel2Max) & ...
    (I(:,:,3) >= channel3Min ) & (I(:,:,3) <= channel3Max);
BW = sliderBW;
%BW = medfilt2(BW, [3 3]);
%BW = bwareaopen(BW,300);
imshow(BW)
