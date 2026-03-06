% Define workspace
workingDir = pwd ;

% Images
imageNames = dir(fullfile(workingDir,"images","*.png"));
imageNames = {imageNames.name}';
imageNames = natsortfiles(imageNames);

% Create Video Object
outputVideo = VideoWriter(fullfile(workingDir,"movie.avi"));
outputVideo.FrameRate = 5;
open(outputVideo)

% Create video
for i = 1:length(imageNames)
   img = imread(fullfile(workingDir,"images",imageNames{i}));
   writeVideo(outputVideo,img)
end
close(outputVideo);