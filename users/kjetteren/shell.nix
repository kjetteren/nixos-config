{ config, lib, ... }: {
  programs.oh-my-posh = {
    enable = true;
    configFile = ./oh-my-posh.yaml;
  };

  programs.zsh = {
    enable = true;
    dotDir = "${config.xdg.configHome}/zsh";
    completionInit = ""; # the system-wide zsh setup already loads completion
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    initContent = lib.mkMerge [
      ''
        bindkey -e
        bindkey "^[[1;5A" beginning-of-line
        bindkey "^[[1;5B" end-of-line
        bindkey "^[[1;5C" forward-word
        bindkey "^[[1;5D" backward-word
        bindkey '^H' backward-kill-word

        # caelestia only recolours terminals that are already open, so load its colours here.
        # Other terminals lack its accent colours, so fastfetch uses blue and magenta there
        if [[ $TERM == alacritty && -r ~/.local/state/caelestia/sequences.txt ]]; then
          command cat ~/.local/state/caelestia/sequences.txt
        elif [[ $TERM == linux ]]; then
          alias fastfetch="fastfetch --config none" # the console font has no icons
        else
          alias fastfetch="fastfetch --color-keys blue --color-title magenta --logo-color-1 blue --logo-color-2 magenta"
        fi
        if (( COLUMNS < 72 )); then
          fastfetch --logo none # the logo would push the text out of the window
        else
          fastfetch
        fi
      ''
      # 1100: after Oh My Posh's own init, which defines an empty set_poshcontext
      (lib.mkOrder 1100 ''
        # Runs before every prompt. Tells the theme how wide the window is, and to
        # leave out the blank line above the prompt on a cleared screen.
        set_poshcontext() {
          export POSH_COLUMNS=$COLUMNS POSH_CURSOR_LINE=$_screen_cleared
          _screen_cleared=0
        }
        _screen_cleared=0
        _note_clear() { [[ $1 == (clear|reset) ]] && _screen_cleared=1 }
        preexec_functions+=(_note_clear)
        clear-screen() { POSH_CURSOR_LINE=1 PS1=''${PS1#$'\n'}; zle .clear-screen }
        zle -N clear-screen

        # Refit the waiting prompt when the window changes width.
        TRAPWINCH() {
          zle || return 0
          while (( COLUMNS != POSH_COLUMNS )); do
            POSH_COLUMNS=$COLUMNS
            omp_repaint_prompt
          done
          return 0
        }
      '')
    ];
    shellAliases = {
      ls = "eza --icons --group-directories-first";
      ll = "eza -lh --icons --group-directories-first";
      la = "eza -a --icons --group-directories-first";
      tree = "eza --tree --icons";
      cat = "bat";
      upgrade = "nix flake update --flake /etc/nixos && nh os switch /etc/nixos";
    };
  };

  xdg.configFile."xfce4/helpers.rc".text = ''
    TerminalEmulator=alacritty
  '';
}
