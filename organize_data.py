#!/usr/bin/env python3
"""
Script to organize TV channel images into Training and Testing sets
Run this in your TV_Training_Data folder
"""

import os
import shutil
from pathlib import Path

def organize_data():
    """Organize images into training and testing sets"""
    
    # Get current directory
    current_dir = Path.cwd()
    
    # Create training and testing directories
    training_dir = current_dir / "Training"
    testing_dir = current_dir / "Testing"
    
    training_dir.mkdir(exist_ok=True)
    testing_dir.mkdir(exist_ok=True)
    
    # Channel folders
    channels = ['CNN', 'Fox', 'MSNBC', 'ABC', 'NBC', 'CBS', 'ESPN', 'Discovery', 'History', 'National_Geographic']
    
    for channel in channels:
        channel_dir = current_dir / channel
        
        if not channel_dir.exists():
            print(f"⚠️  Warning: {channel} folder not found")
            continue
            
        print(f"📁 Processing {channel}...")
        
        # Create channel folders in training and testing
        train_channel_dir = training_dir / channel
        test_channel_dir = testing_dir / channel
        
        train_channel_dir.mkdir(exist_ok=True)
        test_channel_dir.mkdir(exist_ok=True)
        
        # Get all images in channel folder
        image_files = []
        for ext in ['*.jpeg', '*.jpg', '*.png', '*.JPG', '*.JPEG', '*.PNG']:
            image_files.extend(channel_dir.glob(ext))
        
        # Sort images for consistent splitting
        image_files.sort()
        
        # Split: 70% training, 30% testing
        total_images = len(image_files)
        train_count = int(total_images * 0.7)
        
        # Copy training images (first 70%)
        for i, image_file in enumerate(image_files[:train_count]):
            dest_path = train_channel_dir / image_file.name
            shutil.copy2(image_file, dest_path)
            print(f"  📋 Training: {image_file.name}")
        
        # Copy testing images (remaining 30%)
        for image_file in image_files[train_count:]:
            dest_path = test_channel_dir / image_file.name
            shutil.copy2(image_file, dest_path)
            print(f"  🧪 Testing: {image_file.name}")
        
        print(f"  ✅ {channel}: {train_count} training, {total_images - train_count} testing")
    
    print(f"\n🎉 Organization complete!")
    print(f"📁 Training data: {training_dir}")
    print(f"🧪 Testing data: {testing_dir}")
    
    return training_dir, testing_dir

if __name__ == "__main__":
    print("🎯 TV Channel Data Organizer")
    print("=" * 40)
    print("This script organizes your images into Training and Testing sets")
    print("Make sure you're running this in your TV_Training_Data folder")
    print()
    
    # Check if we're in the right directory
    current_dir = Path.cwd()
    expected_folders = ['CNN', 'Fox', 'MSNBC', 'ABC', 'NBC', 'CBS', 'ESPN', 'Discovery', 'History', 'National_Geographic']
    
    found_folders = [f for f in expected_folders if (current_dir / f).exists()]
    
    if len(found_folders) < 5:
        print("❌ Error: This doesn't look like your TV_Training_Data folder")
        print("Expected folders:", expected_folders)
        print("Found folders:", found_folders)
        print("\nPlease run this script from your TV_Training_Data folder")
        exit(1)
    
    print(f"✅ Found {len(found_folders)} channel folders: {found_folders}")
    print()
    
    # Organize data
    training_dir, testing_dir = organize_data()
    
    print("\n📋 Next Steps:")
    print("1. Open Create ML")
    print("2. Create new Image Classification project")
    print("3. Import Training data first")
    print("4. Import Testing data second")
    print("5. Start training!")
