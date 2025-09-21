# TV Training Data Collection Guide

## Quick Start Resources

### 1. GitHub TV Logos Repository (Best Option)
**URL**: https://github.com/danzkigg/tvlogos

**What you get**:
- Organized by country (use "United States" folder)
- High-quality PNG logos
- Multiple logo variations for each channel
- Already organized in folders by channel name

**How to download**:
1. Go to the repository
2. Click "Code" → "Download ZIP"
3. Extract and navigate to "tvlogos/United States/"
4. You'll find folders for: ABC, CBS, CNN, ESPN, Fox, NBC, MSNBC, etc.

### 2. InVID TV Logo Dataset v1.0
**URL**: https://zenodo.org/records/240825

**What you get**:
- 503 logo template files
- Annotations and metadata
- News channel focus (perfect for CNN, Fox, MSNBC)
- Academic quality dataset

### 3. Wikimedia Commons TV Logos
**URL**: https://commons.wikimedia.org/wiki/Category:Logos_of_television_channels

**What you get**:
- Free, high-quality logos
- Multiple formats (SVG, PNG)
- Public domain or creative commons
- Search by channel name

## Recommended Data Collection Strategy

### Phase 1: Logo Collection (Start Here)
1. **Download from GitHub repository** (easiest option)
2. **Select 10-20 high-quality logos per channel**
3. **Organize in folders**:
   ```
   TV_Training_Data/
   ├── CNN/
   │   ├── logo_1.png
   │   ├── logo_2.png
   │   └── logo_3.png
   ├── Fox/
   │   ├── logo_1.png
   │   └── logo_2.png
   └── ...
   ```

### Phase 2: Screenshot Collection
1. **Record TV screenshots** during broadcasts
2. **Capture during**:
   - News segments (logos in corners)
   - Commercial breaks (full-screen logos)
   - Sports events (score overlays)
   - Different shows on each channel

### Phase 3: Data Augmentation
1. **Create variations** of each logo:
   - Different sizes
   - Slightly rotated
   - Different brightness/contrast
   - Different positions on screen

## Target Channels for Your App

Based on your app's configuration, collect data for:
1. **CNN** - News channel
2. **Fox** - Fox News
3. **MSNBC** - News channel
4. **ABC** - Major network
5. **NBC** - Major network
6. **CBS** - Major network
7. **ESPN** - Sports channel
8. **Discovery** - Documentary channel
9. **History** - History Channel
10. **National Geographic** - Educational channel

## Data Quality Guidelines

### Good Training Images:
- ✅ Clear, high-resolution logos
- ✅ Various logo sizes (small corner, large full-screen)
- ✅ Different lighting conditions
- ✅ Multiple logo variations per channel
- ✅ Screenshots from actual broadcasts

### Avoid:
- ❌ Blurry or low-quality images
- ❌ Heavily compressed logos
- ❌ Only one logo variation per channel
- ❌ Logos with heavy text overlays

## Minimum Dataset Requirements

**Per Channel**:
- 15-20 high-quality logo images
- 5-10 actual TV screenshots
- 3-5 different logo sizes/positions

**Total Dataset**:
- 150-200 images minimum
- 200-300 images recommended for good accuracy

## Next Steps After Data Collection

1. **Organize folders** exactly as shown above
2. **Import into Create ML**
3. **Annotate with bounding boxes**
4. **Train your model**
5. **Test and iterate**

## Pro Tips

1. **Start small**: Begin with 3-4 channels, then expand
2. **Quality over quantity**: Better to have fewer, high-quality images
3. **Test early**: Train a small model first to validate your approach
4. **Iterate**: Add more data based on what the model struggles with

