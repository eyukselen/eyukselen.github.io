#docker run --rm -it -p 4000:4000 -v "$PWD:/srv/jekyll" -w /srv/jekyll jekyll/jekyll:latest sh -c 'gem install jekyll-theme-hacker jekyll-seo-tag jekyll-readme-index --no-document && printf "plugins:\n  - jekyll-seo-tag\n  - jekyll-readme-index\n" > /tmp/local.yml && jekyll serve --host 0.0.0.0 --config _config.yml,/tmp/local.yml'
docker run --rm -it \
  -p 4000:4000 \
  -v "$PWD:/srv/jekyll" \
  -w /srv/jekyll \
  ruby:3.1 \
  sh -c '
    set -e

    cat > /tmp/Gemfile <<EOF
source "https://rubygems.org"
gem "github-pages", "= 232", group: :jekyll_plugins
gem "jekyll-readme-index"
gem "webrick"
EOF

    BUNDLE_GEMFILE=/tmp/Gemfile bundle install

    BUNDLE_GEMFILE=/tmp/Gemfile bundle exec jekyll -v

    BUNDLE_GEMFILE=/tmp/Gemfile bundle exec jekyll serve \
      --host 0.0.0.0 \
      --port 4000 \
      --baseurl ""
  '