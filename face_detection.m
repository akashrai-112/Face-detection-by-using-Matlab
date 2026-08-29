cam = webcam;

detector = vision.CascadeObjectDetector;

while true
    img = snapshot(cam);

    bbox = detector(img);

    out = insertObjectAnnotation(img,"rectangle",bbox,"Face detected");

    imshow(out);
    drawnow;
end 