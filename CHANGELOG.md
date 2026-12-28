# Changelog

## Unreleased

## 0.3.1 - 2026-12-27

- When GitHub's rate limit stops a Check for Updates, the alert says when to
  try again instead of showing a bare HTTP 403 (Updraft 0.2.0).
- Move the update checker to the shared Updraft package. RepoMen still never
  downloads an update: the Download button opens the release page. Version
  parsing is now stricter, pre-release ordering follows the SemVer rules, a
  retagged release no longer re-prompts a skipped version, and clicking Check
  for Updates while a check is running now reports that check instead of
  doing nothing. An unparseable version shows a "Couldn't compare versions"
  alert naming the release tag or the installed version, and the release page
  opened is always this repository's GitHub page.
- Detect Codex/ChatGPT Crashpad reports in current and legacy locations, with
  running-app warnings and report-bucket-only reclaim boundaries.
