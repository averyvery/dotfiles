function amp
    set -l dir ~/Code/autobattler-prototype
    if test (count $argv) -eq 0
        omp --cwd $dir
    else if string match -qr '^#?[0-9]+$' -- $argv[1]
        set -l num (string replace -r '^#' '' -- $argv[1])
        omp --cwd $dir "/wayfinder #$num"
    else if string match -qr '^https?://' -- $argv[1]
        omp --cwd $dir "/review $argv[1]"
    else
        echo "amp: expected a ticket number, a URL, or nothing" >&2
        return 1
    end
end
