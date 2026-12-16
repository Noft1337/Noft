if status is-interactive
    # Commands to run in interactive sessions can go here
end
alias ll="ls -l"
alias run_ubuntu_docker="sudo docker run -d --name=ubuntu -v /home/michael/Dockers/ubuntu_thinpro/data:/data ubuntu:latest sleep infinity"
bind \b backward-kill-word
bind \e\[3\;3~ kill-word
bind \e\[3\;5~ kill-word

alias tmux-session="/home/michael/.local/scripts/tmux-sessioner.sh"
alias fish_reload="source ~/.config/fish/config.fish"
set fish_conf "~/.config/fish/config.fish"

set -g tide_left_prompt_items os context pwd kubectl python go git
set -g tide_right_prompt_items

# Use the Apple icon and silver foreground on macOS
if test (uname) = Darwin
    set -g tide_os_icon ''
    set -g tide_os_color '#C0C0C0'
    # Leave tide_os_color_bg unchanged.
	set -g tide_left_prompt_items os context pwd kubectl python go git

	# Use space divider between prompt items.
	set -g tide_left_prompt_separator_same_color ' '

	# Color codes
	set tide_git_color d7ff00
	set tide_git_color_unstable f3005a
	set tide_git_color_urgent 870000

	set tide_pwd_color_dirs 8C3387
	set tide_pwd_color_truncated_dirs 8C3387
	set tide_pwd_colors_anchors 8C3387
	
	set tide_go_color 56B6C2
	set tide_python_color 2563EB
	set tide_kubectl_color F97316

	set fish_color_command '#B58BD0' --theme=default

	# Keybinds
	bind alt-backspace backward-kill-word
	bind alt-\( kill-word
	bind alt-f forward-word
	bind alt-b backward-word
	bind ctrl-right end-of-line
	bind ctrl-left beginning-of-line

	# Work Stuff
	alias claude_die="rm -rf ~/.claude/{backups,debug,file-history,history.jsonl,paste-cache,plans,projects,session-env,shell-snapshots,stats-cache.json,statsig,tasks,todos}"
else

	# set tide_os_bg_color 4D4D4D
	set tide_context_always_display true
	# set tide_context_bg_color 333333
	set tide_context_color_default 1fe300
	set tide_context_color_root f00000 
	set tide_context_hostname_prats 1 
	# if  test (id -u) -eq 0
	# 	set tide_pwd_bg_color 591111
	# end
	# 
	# set tide_git_bg_color d7ff00
	set tide_git_bg_color_unstable f3005a
	set tide_git_bg_color_urgent 870000

end

set _pyenv_path "~/main/bin/activate.fish"
set _pyenv_path_michael "~michael/main/bin/activate.fish"
if test -f $_pyenv_path
	source $_pyenv_path
else if test -f $_pyenv_path_michael
	source $_pyenv_path_michael
end

set STAGE_REL_NAME "pxc-db-stage"
set PROD_REL_NAME "pxc-db-prod"
set OPERATOR_REL_NAME "pxc-operator"
# Namespaces
set STAGE_NAMESPACE "percona-stage"
set PROD_NAMESPACE "percona-prod"
set OPERATOR_NAMESPACE "percona-operator"
set BACKUP_NAME "backup-test-$(date +'%Y-%m-%d')"
set -g CLAUDE_HOME ~/.local/bin/claude
export PATH="$HOME/.local/bin:$PATH"
set -g CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC 1

# Java
set -gx JAVA_HOME (/usr/libexec/java_home -v 21)
