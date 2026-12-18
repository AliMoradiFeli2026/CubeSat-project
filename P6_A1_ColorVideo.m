videoFReader = vision.VideoFileReader('VOsnap2.wmv');
videoPlayer = vision.VideoPlayer;
a=0;

while a==0   %%~isDone(videoFReader)
   frame = step(videoFReader);
  
   frame2=frame(:,600:1900,:);

   step(videoPlayer,frame2);
   
 
I = rgb2lab(frame2);

channel1Min = 44.788;
channel1Max = 94.463;

% Define thresholds for channel 2 based on histogram settings
channel2Min = 56.258;
channel2Max = 70.457;

% Define thresholds for channel 3 based on histogram settings
channel3Min = -30.746;
channel3Max = 41.694;

% Create mask based on chosen histogram thresholds
sliderBW = (I(:,:,1) >= channel1Min ) & (I(:,:,1) <= channel1Max) & ...
    (I(:,:,2) >= channel2Min ) & (I(:,:,2) <= channel2Max) & ...
    (I(:,:,3) >= channel3Min ) & (I(:,:,3) <= channel3Max);
BW = sliderBW;
diff_im2 = bwareaopen(BW,300);
bw = bwlabel(diff_im2, 8);
% Initialize output masked image based on input image.
maskedRGBImage = frame2;

% Set background pixels where BW is false to zero.
maskedRGBImage(repmat(~bw,[1 1 3])) = 0;

   
  
    %Use a median filter to filter out noise
    

    if sum(sum(bw))>10
       figure(1)
       imshow(bw)
       %figure(2)
       % imshow(maskedRGBImage)
    end
    if sum(sum(bw))>= 261000
    a=1
    end
    
end
figure(3)
imshow(frame)
release(videoFReader);
release(videoPlayer);


    