function yzf -a search_term
    if test -z "$search_term"
        echo "err - which package to search for"
        return
    end

    if not set -l results (yay -Ss "$search_term" --color=always)
        echo "No packages found"
        return
    end

    set -l choice (printf "%s\n" $results | awk '/^[^[:space:]]/ && NR > 1 {printf "\0"} {print}' | fzf --read0 --ansi --gap)
    or return      

    yay -S (string split -m1 -f1 ' ' "$choice")
end
