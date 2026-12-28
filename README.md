[![Netlify Status](https://api.netlify.com/api/v1/badges/9f0a7799-e68e-41d3-be03-2fb12ca8d621/deploy-status)](https://app.netlify.com/sites/nostalgic-brattain-dd7388/deploys)

# caleb-www

My personal website which is hosted [here](https://calebschoepp.com).

## Local development

Install [just](https://just.systems/), Hugo 0.168.0, and Node.js 24 to match Netlify.

```bash
just setup
just dev
```

Run `just` to list all commands. Use `just build` for a production build or `just preview` to serve it at http://localhost:8080 (requires Python 3).

## Analytics

`netlify.toml` sets `HUGO_GOATCOUNTER_CODE` only for production.
Local builds and deploy previews omit the tracking script by default.
To verify a deployment, visit a post and check for its path in the
[GoatCounter dashboard](https://calebschoepp.goatcounter.com/).

## Writing a new post

```bash
git checkout -b caleb/my-blog-post-name
just post my-blog-post-name
```

This creates a draft in `content/blog/<current year>/` and opens it in VS Code using the `code` CLI. Run `just dev` to preview drafts and future posts.

## Writing a note

```bash
just observation                         # Observation
just link 'https://example.com/article'  # Link with an external source
```

## Syndicated posts

If I write a post somewhere else (like a company blog) I have two options. I can either redirect to it by setting the `redirectUrl` and `customReadingTime` params. Or I can have my own copy of it and then set the `canonicalUrl` param.
