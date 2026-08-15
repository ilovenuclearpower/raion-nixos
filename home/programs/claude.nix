{config, lib, pkgs, inputs, unstable, ... }:
let
  claudeConfig = {
    # Permissions
    permissions = {
      allow = [
        # File operations
        "Read"
        "Edit"
        "Write"
        "Glob"
        "Grep"
        "NotebookEdit"

        # Web
        "WebSearch"
        "WebFetch"

        # Subagents
        "Task(Explore)"
        "Task(Plan)"

        # Git
        "Bash(git add *)"
        "Bash(git checkout *)"
        "Bash(git commit *)"
        "Bash(git diff *)"
        "Bash(git log *)"
        "Bash(git status *)"
        "Bash(git branch *)"
        "Bash(git merge *)"
        "Bash(git stash *)"
        "Bash(git fetch *)"
        "Bash(git rebase *)"
        "Bash(git tag *)"
        "Bash(git remote *)"

        # GitHub CLI
        "Bash(gh pr *)"
        "Bash(gh issue *)"
        "Bash(gh repo *)"
        "Bash(gh api *)"
        "Bash(gh run *)"

        # Cargo / Rust
        "Bash(cargo build *)"
        "Bash(cargo test *)"
        "Bash(cargo run *)"
        "Bash(cargo check *)"
        "Bash(cargo clippy *)"
        "Bash(cargo fmt *)"
        "Bash(cargo add *)"
        "Bash(cargo remove *)"

        # AWS CLI
        "Bash(aws s3 *)"
        "Bash(aws ec2 *)"
        "Bash(aws iam *)"
        "Bash(aws lambda *)"
        "Bash(aws cloudformation *)"
        "Bash(aws sts *)"
        "Bash(aws logs *)"
        "Bash(aws ssm *)"

        # GCP CLI
        "Bash(gcloud *)"
        "Bash(gsutil *)"

        # Common dev tools
        "Bash(nix *)"
        "Bash(nixos-rebuild *)"
        "Bash(npm *)"
        "Bash(npx *)"
        "Bash(node *)"
        "Bash(python *)"
        "Bash(python3 *)"
        "Bash(pip *)"
        "Bash(pip3 *)"
        "Bash(make *)"
        "Bash(cmake *)"
        "Bash(docker *)"
        "Bash(docker-compose *)"
        "Bash(kubectl *)"
        "Bash(terraform *)"
        "Bash(ls *)"
        "Bash(cat *)"
        "Bash(head *)"
        "Bash(tail *)"
        "Bash(wc *)"
        "Bash(sort *)"
        "Bash(mkdir *)"
        "Bash(cp *)"
        "Bash(mv *)"
        "Bash(touch *)"
        "Bash(chmod *)"
        "Bash(which *)"
        "Bash(env *)"
        "Bash(echo *)"
        "Bash(pwd)"
      ];
      deny = [
        # Destructive operations - require manual approval
        "Bash(rm -rf *)"
        "Bash(git push --force *)"
        "Bash(git reset --hard *)"
        "Bash(git clean -f *)"
        "Bash(dd *)"
        "Bash(mkfs *)"

        # Sensitive file reads
        "Read(.env)"
        "Read(.env.*)"
      ];
    };

    # Agent Teams (experimental)
    env = {
      CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS = "1";
    };
    teammateMode = "auto";

    # Behavior
    respectGitignore = true;
    showTurnDuration = true;
  };
in
{
  home.file = {
    ".claude/settings.json" = {
      recursive = true;
      text = builtins.toJSON claudeConfig;
    };
  };
  home.packages = with pkgs; [
    unstable.claude-code
  ];
}
