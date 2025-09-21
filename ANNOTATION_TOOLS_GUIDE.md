# TV Channel Annotation Tools Guide

## Option 1: Create ML Built-in Tool (Recommended)

### Correct Create ML Workflow:
1. **Import Images**: Select all your images at once
2. **Create ML displays them**: Shows thumbnails in a grid
3. **Click any image**: Opens annotation interface
4. **Draw bounding boxes**: Around channel logos
5. **Assign labels**: Select from dropdown (CNN, Fox, NBC, etc.)
6. **Create ML handles JSON**: Automatically creates annotation files

### If Create ML Import Still Fails:
- Try importing **one channel folder at a time**
- Make sure images are **actual image files** (not folders)
- Check file extensions are **.jpeg, .jpg, or .png**

## Option 2: LabelImg (Free Desktop Tool)

### Installation:
```bash
pip install labelImg
```

### Usage:
1. **Open LabelImg**
2. **Set output format**: YOLO (for object detection)
3. **Load images**: File → Open Dir → Select your TV_Training_Data folder
4. **Annotate**: Draw boxes around logos, assign labels
5. **Save**: Creates XML files (convert to JSON later)

## Option 3: Roboflow (Online Tool)

### Steps:
1. **Go to**: roboflow.com
2. **Create free account**
3. **Upload dataset**: Drag your TV_Training_Data folder
4. **Annotate online**: Draw bounding boxes in web interface
5. **Export**: Download as JSON format

## Option 4: Manual JSON Creation (Advanced)

If you want to create JSON manually, here's the exact format:

```json
{
  "annotations": [
    {
      "image": "cnn1.jpeg",
      "annotations": [
        {
          "label": "CNN",
          "coordinates": {
            "x": 100,
            "y": 50,
            "width": 200,
            "height": 100
          }
        }
      ]
    }
  ]
}
```

### Coordinate System:
- **x, y**: Top-left corner of bounding box
- **width, height**: Size of bounding box
- **All values**: In pixels, relative to image dimensions

## Recommended Workflow

1. **Try Create ML first** - it's the easiest
2. **If that fails, use LabelImg** - it's free and works well
3. **Export to Create ML format** when done

## Troubleshooting Create ML Import

### Common Issues:
- **"No readable JSON files"**: You're selecting folders instead of images
- **"Unable to find images"**: Check file paths and extensions
- **Import hangs**: Try smaller batches of images

### Solutions:
- **Select images, not folders**
- **Use Cmd+A to select all images**
- **Import one channel at a time if needed**

