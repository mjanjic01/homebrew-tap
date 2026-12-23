# Homebrew tap

[Homebrew](https://brew.sh) formulas for these programs:

| Program | Install |
| --- | --- |
| [vestty](https://github.com/mjanjic01/vestty): draw, write and post to your Vestaboard from the terminal | `brew install mjanjic01/tap/vestty` |

The formula installs the program from the vestty release, and compares its checksum first.

A workflow looks for a new vestty release each day and updates the formula. To start it immediately, run this command:

```bash
gh workflow run formula.yml --repo mjanjic01/homebrew-tap
```

GitHub stops the daily check after 60 days without a commit. The command above still works then.
