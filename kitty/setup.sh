#!/bin/bash
# Create config directory
mkdir -p ~/.config/kitty

# Basic config (optional)
cat > ~/.config/kitty/kitty.conf << 'EOF'
# Enable clipboard control
clipboard_control write-clipboard write-primary read-clipboard read-primary

# Font
font_family      monospace
font_size        11.0

# Optional: enable ligatures
disable_ligatures never
EOF
