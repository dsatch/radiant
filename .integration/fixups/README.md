# Fix-ups

- `positioning-in-gemspec.patch`: `page-ordering` (#471) adds the
  positioning gem to the Gemfile, but with `rails8-gemspec` Radiant's
  dependencies live in `radiant.gemspec`, so the integration branch moves
  it there and requires it in `config/application.rb`. Whichever of the
  two merges upstream second should make this change itself.
- `stdlib-ostruct-in-gemspec.patch`: `declare-ostruct` (#484) adds the
  ostruct gem to the Gemfile, which Ruby 4.0 no longer includes; with
  `rails8-gemspec` it goes in `radiant.gemspec`. Made after
  `positioning-in-gemspec.patch`, which it follows in name order. Whichever
  of #483 and #484 merges upstream second should make this change itself.
- `page-tree-rows-html5.patch`: `active-storage` loads Active Storage,
  which pulls in the part of Rails that applies Rails 8's test default of
  reading pages with an HTML5 parser; before, Radiant's tests read them as
  HTML4 by accident. HTML5 drops the bare table rows the page tree's
  children action answers, which the tests from `463-page-tree-expand`
  (#479) and `page-reorder` (#471) read, so this reads them inside a table.
  It touches only those two test files. Whichever of #479 and
  #485 (`active-storage`) merges upstream second should make this change itself.
- `rails-i18n-in-gemspec.patch`: `i18n-fallbacks` (#486) adds the rails-i18n
  gem to the Gemfile; with `rails8-gemspec` it goes in `radiant.gemspec`
  and in `config/application.rb`'s list of gems to require.
  Whichever of #483 and the #486 fix merges upstream second should make
  this change itself.
- `settings-checked-in-tests.patch`: `settings-validation` checks a
  setting's value against its definition again. Two tests from other
  branches store a value the definition refuses on purpose: `page-move`'s
  (#471) child order test stores a hostile order to check the fallback,
  and `i18n-fallbacks`' (#486) test stores Dutch, which Radiant's own
  tests don't install. Both now store their row without the check, as an
  older database might hold it. Whichever of the three merges upstream
  after `settings-validation` should make this change itself.
