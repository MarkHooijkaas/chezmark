if status is-interactive
    # Commands to run in interactive sessions can go here
    abbr cm chezmoi
    abbr cmg chezmoi git
    abbr cmgs chezmoi git status
    abbr cmgc chezmoi git commit
    abbr cmgp chezmoi git push
    abbr cmcd chezmoi cd
    abbr cmr chezmoi re-add
    abbr cma chezmoi add
    abbr cmd chezmoi diff
    abbr cmap chezmoi apply
    abbr cmup chezmoi update
    abbr cmun chezmoi unmanaged
    abbr --set-cursor='%' cme chezmoi edit --apply ~/.config/%
    abbr zk 'zellij setup --dump-keybinds default | less'

    # https://www.reddit.com/r/fishshell/comments/1he9bd8/what_are_you_abbreviations/
    abbr --position anywhere --add p0 "&> /dev/null" # Pipe everything to /dev/null
    abbr --position anywhere --add pm "| less"
    abbr --position anywhere --add py " -o yaml | less"

    abbr m less
    abbr f fresh
    abbr --position anywhere mm "| less"
    zoxide init fish | source
    bind ctrl-z 'fg 2>/dev/null; commandline -f repaint' # https://github.com/helix-editor/helix/wiki/Recipes#fish

    abbr kl kubectl --context ifed-lab
    abbr kd kubectl --context ifed-dev
    abbr kp kubectl --context ifed
    abbr kex kubectl --context ifed-exam
    abbr ked kubectl --context edusupport

    abbr fcr source ~/.config/fish/config.fish # fish/config reload

    abbr gclrug --set-cursor='%' git clone git@github.com:rijksuniversiteit-groningen/%.git
    abbr gclm --set-cursor='%' git clone git@github.com:MarkHooijkaas/%.git
    abbr gclk --set-cursor='%' git clone git@github.com:kisst-org/%.git
    abbr gg lazygit
    abbr g    git
    abbr gd   git diff
    abbr gs   git status
    abbr gcb  git checkout -b
    abbr gph  git push
    abbr gpl  git pull
    abbr gpa  git add --patch
    abbr gsw  git switch

    abbr gl  'git log --format="%h %ai  %an  %s"'
    abbr gll 'git log --all --decorate --oneline --graph'
    abbr --set-cursor='%' -- gcm  'git commit -m "%"'
    abbr --set-cursor='%' -- gcma 'git commit -m "%" -a'

    set -gx EDITOR hx
end
