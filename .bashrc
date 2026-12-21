#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# alias ls='ls --color=auto'
# alias grep='grep --color=auto'
# PS1='[\u@\h \W]\$ '

deep() {
    if [ $# -eq 0 ]; then
        open "https://chat.deepseek.com/"
    else
        # URL-кодирование через printf и sed (чистый bash)
        question=$(printf '%s' "$*" | sed 's/ /%20/g; s/"/%22/g; s/#/%23/g; s/&/%26/g; s/+/%2B/g')
        open "https://chat.deepseek.com/?q=${question}"
        echo "Отправлено: $*"
    fi
}
