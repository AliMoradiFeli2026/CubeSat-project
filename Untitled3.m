videoFReader=vision.VideoFileReader('VOsnap2.wmv');
videoPlayer=vision.VideoPlayer;
while 1
    frame=step(videoFReader);
    frame2=frame(:,600:1900,:);
    step(videoPlayer,frame2);
end