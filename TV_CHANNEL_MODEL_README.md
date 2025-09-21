# TV Channel Recognition ML Model

## Overview
This app requires a Core ML model trained to recognize TV screens and identify specific TV channels. The current `ObjectDetector.mlmodel` is a placeholder that was trained on food objects (breakfast items) and needs to be replaced with a TV channel detection model.

## Required Model Capabilities

### Object Detection Classes
The model should be trained to detect the following objects:

#### TV Screen Detection
- `tv_screen` - Generic TV screen detection
- `television` - Alternative TV screen identifier
- `monitor` - Computer/TV monitor detection

#### Channel Identification
The model should recognize these 10 US TV channels:
- `cnn` - CNN
- `fox` - Fox News
- `msnbc` - MSNBC
- `abc` - ABC
- `nbc` - NBC
- `cbs` - CBS
- `espn` - ESPN
- `discovery` - Discovery Channel
- `history` - History Channel
- `national_geographic` - National Geographic

## Model Training Requirements

### Training Data
- Collect screenshots/recordings from each TV channel
- Include various program types (news, sports, entertainment, documentaries)
- Capture different logo positions and sizes
- Include both HD and standard definition content
- Collect data during different times of day for lighting variations

### Model Architecture
- Use YOLO (You Only Look Once) or similar object detection architecture
- Minimum input resolution: 640x480 pixels
- Output: Bounding boxes with confidence scores for each class

### Training Considerations
- Focus on logo recognition rather than program content
- Include negative examples (non-TV screens)
- Augment data with different lighting conditions
- Consider temporal consistency for video streams

## Implementation Notes

### Current Model Replacement
1. Replace `BreakfastFinder/ObjectDetector.mlmodel` with the new TV channel model
2. Ensure the model file is named `ObjectDetector.mlmodelc` (compiled Core ML format)
3. The model should output `VNRecognizedObjectObservation` objects with appropriate labels

### Channel Name Mapping
The app includes a `isChannelName()` function that checks for these channel identifiers:
```swift
let channelNames = ["cnn", "fox", "msnbc", "abc", "nbc", "cbs", "espn", "discovery", "history", "national geographic"]
```

### Haptic Feedback
- **Screen Detection**: Single haptic pulse (0.6 intensity, 0.3 sharpness)
- **Channel Identification**: Double haptic pulse (0.8 intensity, 0.7 sharpness)

## Testing Recommendations
1. Test with live TV feeds
2. Test with recorded content
3. Test with different TV sizes and distances
4. Test in various lighting conditions
5. Verify haptic feedback timing and intensity

## Model Performance Expectations
- Minimum confidence threshold: 70% for reliable channel identification
- Real-time processing capability on iOS devices
- Support for multiple simultaneous detections

