# List available commands
default:
    @just --list

# Install dependencies
setup:
    npm ci

# Start the development server with drafts and future posts
dev:
    hugo server -D -F

# Build the production site
build:
    HUGO_ENV=production HUGO_ENABLEGITINFO=true hugo --gc --minify

# Preview the production build at http://localhost:8080
preview: build
    python3 -m http.server 8080 --bind 127.0.0.1 --directory public

# Create a draft blog post in the current year's folder
post slug:
    path="blog/$(date +%Y)/"{{quote(slug)}}.md && \
        hugo new content "$path" && code "content/$path"

# Create an observation note
observation: (_note "observation")

# Create a link note and try to fill in the page title
link url: (_note "link" url)

_note kind url="":
    #!/usr/bin/env bash
    set -eu
    export HUGO_NOTE_SOURCE={{quote(url)}}
    export HUGO_NOTE_SOURCE_TITLE=""
    if [[ {{quote(kind)}} == link ]]; then
        if [[ ! $HUGO_NOTE_SOURCE =~ ^https?://[^/?#[:space:]]+[^[:space:]]*$ ]]; then
            echo "Provide an HTTP or HTTPS URL." >&2
            exit 1
        fi
        # Read only the start of the page. Missing tools or network failures are fine.
        html=$(curl -fgsL --proto '=http,https' --max-time 5 "$HUGO_NOTE_SOURCE" | head -c 262144)
        page_text() {
            printf '<?xml encoding="UTF-8"?>%s' "$html" | \
                xmllint --html --nonet --recover --xpath "normalize-space($1)" - 2>/dev/null
        }
        HUGO_NOTE_SOURCE_TITLE=$(page_text '//meta[@property="og:title" or @name="og:title"]/@content') || true
        if [[ -z $HUGO_NOTE_SOURCE_TITLE ]]; then
            HUGO_NOTE_SOURCE_TITLE=$(page_text '//head/title') || true
        fi
    fi
    next=1
    for file in content/notes/*.md; do
        if [[ $file =~ /([0-9]+)\.md$ ]]; then
            id=$((10#${BASH_REMATCH[1]}))
            if (( id >= next )); then next=$((id + 1)); fi
        fi
    done
    path=$(printf 'notes/%04d.md' "$next")
    hugo new content "$path"
    code "content/$path"

# Remove generated site files and resources
clean:
    rm -rf public resources
