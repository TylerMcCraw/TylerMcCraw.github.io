<pre>              __    __               __                       __         
            /'__`\ /\ \             /\ \                     /\ \        
 __  __  __/\_\L\ \\ \ \____    ____\ \ \___      __     _ __\ \ \/'\    
/\ \/\ \/\ \/_/_\_<_\ \ '__`\  /',__\\ \  _ `\  /'__`\  /\`'__\ \ , <    
\ \ \_/ \_/ \/\ \L\ \\ \ \L\ \/\__, `\\ \ \ \ \/\ \L\.\_\ \ \/ \ \ \\`\  
 \ \___x___/'\ \____/ \ \_,__/\/\____/ \ \_\ \_\ \__/.\_\\ \_\  \ \_\ \_\
  \/__//__/   \/___/   \/___/  \/___/   \/_/\/_/\/__/\/_/ \/_/   \/_/\/_/
</pre>

## Build the blog

Use Ruby 4.0, Bundler 4, the GitHub CLI and jq. From the repository root, run

```sh
bundle install
bash _scripts/portfolio.sh
JEKYLL_ENV=production bundle exec jekyll build
```

The script uses your GitHub CLI login to fetch public projects for the portfolio.
Run it again to refresh the list. Use `bundle exec jekyll serve` for local previews.
Pushing to `master` runs [Publish blog](.github/workflows/pages.yml), which builds
from `Gemfile.lock` and deploys `_site` to GitHub Pages.

## Resources
[Jekyll](https://jekyllrb.com)
[Poole](https://github.com/poole/poole)
[Hyde](https://github.com/poole/hyde)
[Ruby](https://www.ruby-lang.org)
[Sass](https://sass-lang.com)

[MIT license](LICENSE.md)
