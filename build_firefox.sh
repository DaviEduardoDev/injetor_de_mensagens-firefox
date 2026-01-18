#!/bin/bash

# Directory name for the Firefox build
DIST_DIR="firefox_dist"

# Remove existing directory if it exists
rm -rf "$DIST_DIR"

# Create the directory
mkdir "$DIST_DIR"

# Copy essential files
echo "Copying files..."
cp manifest.json "$DIST_DIR/"
cp *.js "$DIST_DIR/"
cp *.html "$DIST_DIR/"
cp *.png "$DIST_DIR/"
cp vite.svg "$DIST_DIR/"
cp -r assets "$DIST_DIR/"

echo "Firefox build created in directory: $DIST_DIR"

# Create zip for store upload
ZIP_NAME="injetor-de-mensagens-firefox.zip"
echo "Creating zip file for store upload..."
rm -f "$ZIP_NAME"
cd "$DIST_DIR"
zip -r "../$ZIP_NAME" .
cd ..

echo "--------------------------------------------------------"
echo "Build complete!"
echo "1. To test: Load '$DIST_DIR/manifest.json' in 'about:debugging'"
echo "2. To publish: Upload '$ZIP_NAME' to addons.mozilla.org"
echo "--------------------------------------------------------"
