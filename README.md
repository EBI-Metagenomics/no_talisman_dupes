# No Talisman dupes
A pre-commit hook to ensure `filesname:`s in your `.talismanrc` config appear no more than once.

[Talisman](https://thoughtworks.github.io/talisman/) is a tool to check for potential secrets leaking into your codebase, 
e.g. in a pre-commit settings it will disallow you to commit a file with `password: verysecretstuff`.

## Why?
Often, you may get a Talisman warning, check it, and decide to include the suggested checksum in your `.talismanrc` config file.
This asserts you have checked the file in question and it is a false alarm, e.g. `my_python_dict = {key: value for key, value in other_dict.items()}`
would raise an alarm for `key`.

Over time you may accidentally create duplicate entries in `.talismanrc`, with old (useless) checksums followed by newer checksums of the edited file.

This hook prevents this.

## Usage
In your `.pre-commit-config.yaml`:
```yaml
---
repos:
  - repo: https://github.com/thoughtworks/talisman
    rev: 'v1.37.0'
    hooks:
      - id: talisman-commit
        entry: cmd --githook pre-commit
  - repo: https://github.com/ebi-metagenomics/no_talisman_dupes
    rev: 'v0.1.0'
    hooks:
      - id: talisman-no-duplicate-filenames
```

## Example output:
```
talisman.................................................................Passed
Talisman .talismanrc duplicate filename check............................Failed
- hook id: talisman-no-duplicate-filenames
- exit code: 1
Duplicate filename entries in .talismanrc:
my_python_oops.py
```
