# Blog
Custom blog written with Astro.

Builds Markdown files to HTML during the build process.

## Custom Markdown
Various custom extensions to Markdown written specifically for this blog are included in `/src/plugins`. Here's their documentation:

### Spoilers
To prevent readers from seeing spoilers they may not wish to see, use the following syntax:
```md
{{[Content this is a spoiler of]
The spoilered content. The user will be required to confirm they want to see spoilers for this to unfurl.
Also supports multiline content.
}}
```
