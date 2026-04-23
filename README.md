# Media Files Automation Scripts (PowerShell)

A collection of PowerShell utilities for batch processing media files: renaming by pattern and smart resizing using ImageMagick.

## 🛠 Features
- **Batch Rename**: Extracts numbers from existing filenames and renames them to a specific pattern (e.g., `logo[number].png`).
- **Smart Resize**: Resizes images to a fixed resolution (e.g., 200x200) while maintaining aspect ratio using a white background padding.

## 📋 Prerequisites
The resizing script requires **ImageMagick**.
1. Download: [ImageMagick Official Site](https://imagemagick.org/script/download.php)
2. **Important**: During installation, check the box **"Add to PATH"**.

## 🚀 Usage

### 1. Batch Rename & Format Convert
Run this command in your target folder to rename all files to `logo + [extracted_number].png`:
```powershell
Get-ChildItem -Filter *.* | ForEach-Object { 
    if ($_.Name -match '(\d+)') { 
        $num = $matches[1]; 
        Rename-Item $_ -NewName ("logo" + $num + ".png") 
    } 
}
```

### 2. Batch Resize with Padding
To resize all `.png` files to 200x200 with a white background:
```powershell
Get-ChildItem -Filter '*.png' | ForEach-Object { 
    magick $_.FullName -resize 200x200 -background white -gravity center -extent 200x200 "$($_.FullName)" 
}
```

## 📝 Configuration
- To change the name pattern, replace `"logo"` in the first script.
- To change the output size, replace `200x200` with your desired dimensions.