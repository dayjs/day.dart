# Day.dart

## Development

- Return a new `Day` when changing a value.
- Test behavior changes, including relevant date and time zone boundaries.
- Update `API.md`, `PLUGINS.md`, or `I18N.md` as needed.
- Run these checks with Dart 3.x for code changes and releases.

  ```sh
  dart pub get && dart format . && dart analyze && dart test
  ```

## Stable releases

1. On a clean `master`, run `git pull --ff-only origin master`. Review changes since the last release. Check remote tags, GitHub Releases, and pub.dev for version conflicts.
2. Set `version: X.Y.Z` in `pubspec.yaml`. In `CHANGELOG.md`, move user-facing changes from `## [Unreleased]` to `## [X.Y.Z] - YYYY-MM-DD` directly below it. End merged PR entries with the full PR link.
3. Run the checks above. Commit only those two files as `chore: release vX.Y.Z`. Review files and warnings from `dart pub publish --dry-run`. Stop here for preparation-only requests.
4. Tag the final commit to trigger [Release](.github/workflows/release.yml).

   ```sh
   git tag -a vX.Y.Z -m "vX.Y.Z" HEAD
   git push --atomic --no-follow-tags origin refs/heads/master refs/tags/vX.Y.Z
   ```

5. Follow the workflow to completion. Verify the remote tag, version-specific notes, and comparison link. Install the exact pub.dev version in a temporary project, compare files against the tag, and test the changed behavior. Report both release links.

Check publication status before retrying. If pub.dev succeeded, retry only the failed GitHub Release job. Never move published tags.
