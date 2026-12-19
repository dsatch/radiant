# The integration branch

`integration` on dsatch/radiant is upstream `rails8` with every feature
branch that's waiting for review merged in. Sites and extensions that need
those features before they're merged upstream build against it:

```ruby
gem "radiant", github: "dsatch/radiant", branch: "integration"
```

Each feature still goes upstream as its own pull request, so nothing waits
on this branch, and nothing here needs to be merged upstream.

## Rules

- **Build features on their own branches**, from `upstream/rails8`, or from
  the feature branch they depend on. Never from `integration`, and never
  commit features to it: its own commits are only merges and these notes.
- **Add each new branch** to `.integration/branches`, after any branch it
  depends on, and run `.integration/rebuild`.
- **Someone else's upstream pull request** can be listed as `#NNN`. The
  rebuild merges it as it stands on radiant/radiant, so it picks up their
  later changes. Branches we depend on that clash with it are changed so
  they merge cleanly, as page-move was for #470.
- **If a rebuild stops at a conflict**, resolve it, `git add` the files,
  `git commit`, and run `.integration/rebuild` again. It resumes with the
  notes it saved in `.git/integration-notes`, and the resolution is
  remembered for later rebuilds. Git can't remember a resolution where one
  side deletes a file the other changes: change the feature branch instead.
- **After a pull request is merged upstream**, remove its line and rebuild.
  The branch then comes from `rails8` itself.
- **Fix-ups** go in `.integration/fixups/` as patches, for changes needed
  only where two branches meet that a merge can't record, such as moving a
  dependency one branch adds to the Gemfile into the gemspec another
  branch creates. Remove a fix-up once both branches are merged upstream
  and the change is made there.
- **Rebuild whenever `rails8` or a feature branch changes.** The branch is
  rebuilt rather than added to, so it always matches upstream plus the
  listed branches, and its history is replaced: push it with
  `git push --force-with-lease origin integration`.
