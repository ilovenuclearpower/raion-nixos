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

        # Designer-owned Tamers corpus - READ-ONLY BY POLICY, copy-first always.
        # The TrueNAS "fileshare" share is NFS-mounted here at ~/rocinante
        # (192.168.4.89:/mnt/cant/fileshare); the designer's root files live in
        # sirj/Tamers and the mount is rw. Deny the WHOLE tree, not just
        # sirj/Tamers, so a remount or a new subdir cannot slip past.
        # NOTE: Bash redirection is NOT covered by these rules - copy-first
        # stays load-bearing regardless.
        "Edit(//home/hik/rocinante/**)"
        "Write(//home/hik/rocinante/**)"
        "NotebookEdit(//home/hik/rocinante/**)"

        # Same share if it is ever remounted via gvfs or a system mount point.
        # gvfs rules are deliberately whole-tree: the gvfs dir name encodes how
        # the share was discovered, so a share-specific rule silently misses a
        # remount via the network browser.
        "Edit(//run/user/1000/gvfs/**)"
        "Write(//run/user/1000/gvfs/**)"
        "NotebookEdit(//run/user/1000/gvfs/**)"
        "Edit(//mnt/fileshare/**)"
        "Write(//mnt/fileshare/**)"
        "NotebookEdit(//mnt/fileshare/**)"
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
