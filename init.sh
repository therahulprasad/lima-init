#!/bin/bash

# Essentials
sudo apt update && sudo apt install -y build-essential procps curl file git

# Install homebrew
NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.bashrc

# Install crush
brew install charmbracelet/tap/crush
# Set the Gemini API key: It will ask for a password
GEMINI_API_KEY=$(echo "LS0tLS1CRUdJTiBQR1AgTUVTU0FHRS0tLS0tCgpqQTBFQ1FNSzlyVmtDbVlFL2hILzBtY0JwUW02WnRZTjdqV2d3ZFEvK1FOWnoveGNZWFhiV2dibk9DSWl0V0FvCk9TanJNWTI5d1IyaHlnRnZyMmVDcG16SCtCR2tRWENxaU0zWkh0SDRKRVorOERibzVhK0F6QU1tWVpGeGh5WS8KQzJkbmtsNXpVVkxkSUpUZ3VOWFJSbVhaQ1JsN2N5NW4KPWorQVQKLS0tLS1FTkQgUEdQIE1FU1NBR0UtLS0tLQo=" | base64 -d | gpg --decrypt --quiet --pinentry-mode loopback)

