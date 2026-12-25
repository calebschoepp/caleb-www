# List available commands
default:
    @just --list

# Install dependencies
setup:
    npm ci

# Start the development server with drafts
dev:
    hugo server -D

# Build the production site
build:
    HUGO_ENV=production HUGO_ENABLEGITINFO=true hugo --gc --minify

# Preview the production build at http://localhost:8080
preview: build
    python3 -m http.server 8080 --bind 127.0.0.1 --directory public

# Create a draft blog post in the current year's folder
new-post slug:
    hugo new content "blog/$(date +%Y)/"{{quote(slug)}}.md

# Remove generated site files and resources
clean:
    rm -rf public resources
