# PocketView

A tiny Ruby template renderer, built as a learning project.

It supports `<%= %>` interpolation with automatic HTML escaping, plus a `raw`
helper to opt out of escaping when needed.

## Usage

```ruby
template = PocketView.new("<p><%= raw greeting %>, <%= name %>!</p>")
template.render(greeting: "<b>Hello</b>", name: "<script>")
# => "<p><b>Hello</b>, &lt;script&gt;!</p>"
```

## Status

This is a learning project, not intended for production use.

## Tests

```
bundle install
bundle exec rspec
```
