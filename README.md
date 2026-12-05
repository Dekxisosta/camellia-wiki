# Camellia

Shared setting and writing wiki for the **Camellia-verse**, with **Sonderfeld** as the first project.

This repo is a Jekyll site that publishes to GitHub Pages using the Just the Docs theme.

## Publish

1. Run `./publish.sh` (or `publish.ps1` on Windows PowerShell). It pushes everything to `https://github.com/Dekxisosta/camellia-wiki`.
2. Edit `_config.yml`: set `url` and the GitHub link to your username.
3. In the repo, go to **Settings > Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**, pick your main branch and `/ (root)`, then save.
5. The site appears at `https://Dekxisosta.github.io/camellia-wiki/` after a minute or two.

If the repo has a different name, change `baseurl` in `_config.yml` to match.

## Preview locally

```
bundle install
bundle exec jekyll serve
```

## Contributing

See `contributing.md`.

> This is a development wiki and contains spoilers.
