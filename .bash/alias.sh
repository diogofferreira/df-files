# System specific
# ow: other-writable directories in underlined blue instead of blue on green
alias ls="LS_COLORS='ow=01;34;04' ls --color"
alias ll='ls -l --color=auto'
alias hypr='uwsm start hyprland.desktop'

# Laptop + monitor setup management
function internal_configs() { 
    rm ~/.Xdefaults 
    rm ~/.Xresources 
    rm ~/.xinitrc 
    ln -f -s ~/.Xdefaults-internal ~/.Xdefaults 
    ln -f -s ~/.Xresources-internal ~/.Xresources 
    ln -f -s ~/.xinitrc-internal ~/.xinitrc 
} 
  
function external_configs() { 
    rm ~/.Xdefaults 
    rm ~/.Xresources 
    rm ~/.xinitrc 
    ln -f -s ~/.Xdefaults-external ~/.Xdefaults 
    ln -f -s ~/.Xresources-external ~/.Xresources 
    ln -f -s ~/.xinitrc-external ~/.xinitrc 
} 
  
function external_1mon() { 
    rm ~/.Xdefaults 
    rm ~/.Xresources 
    rm ~/.xinitrc 
    ln -f -s ~/.Xdefaults-1mon ~/.Xdefaults 
    ln -f -s ~/.Xresources-1mon ~/.Xresources 
    ln -f -s ~/.xinitrc-1mon ~/.xinitrc 
}

function startx-internal() { 
    internal_configs 
    startx 
} 

function startx-external() { 
    external_configs 
    startx 
} 

function startx-1mon() {
    external_1mon
    startx
}

move-1mon() {
    xrandr --output HDMI-1 --primary --auto --output eDP-1 --auto --left-of HDMI-1
    killall -q polybar
    sleep 5
    i3-msg restart
}
    
move-internal() {
    xrandr --output eDP-1 --mode 1920x1080 --primary --output HDMI-1 --off
    killall -q polybar
    sleep 5
    i3-msg restart
}

resolve-convert() {
    local mode="sq"
    local input_dir="."

    # Parse arguments
    for arg in "$@"; do
        case "$arg" in
            --proxy)
                mode="lb"
                ;;
            --sq)
                mode="sq"
                ;;
            --help|-h)
                echo "Usage: resolve-convert [--proxy|--sq] [directory]"
                echo
                echo "  --proxy   DNxHR LB  - smaller files, ideal for editing"
                echo "  --sq      DNxHR SQ  - higher-quality intermediate (default)"
                return 0
                ;;
            *)
                input_dir="$arg"
                ;;
        esac
    done

    # Dependencies
    for cmd in ffmpeg ffprobe realpath; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            echo "Error: '$cmd' is not installed."
            return 1
        fi
    done

    if [[ ! -d "$input_dir" ]]; then
        echo "Error: '$input_dir' is not a valid directory."
        return 1
    fi

    input_dir="$(realpath "$input_dir")"

    local output_dir
    local profile
    local profile_name
    local suffix

    if [[ "$mode" == "lb" ]]; then
        profile="dnxhr_lb"
        profile_name="DNxHR LB"
        output_dir="$input_dir/Resolve-Proxies"
        suffix="_proxy"
    else
        profile="dnxhr_sq"
        profile_name="DNxHR SQ"
        output_dir="$input_dir/Resolve-Ready"
        suffix="_resolve"
    fi

    mkdir -p "$output_dir" || {
        echo "Error: could not create '$output_dir'."
        return 1
    }

    # Load files into memory first.
    # This prevents ffmpeg/ffprobe from interfering with find's stdin.
    local -a files=()

    mapfile -d '' files < <(
        find "$input_dir" \
            -maxdepth 1 \
            -type f \
            \( \
                -iname '*.mp4' -o \
                -iname '*.mov' -o \
                -iname '*.mkv' -o \
                -iname '*.m4v' -o \
                -iname '*.avi' -o \
                -iname '*.webm' \
            \) \
            -print0
    )

    local total="${#files[@]}"
    local converted=0
    local skipped=0
    local failed=0

    echo "DaVinci Resolve Media Converter"
    echo "Input:   $input_dir"
    echo "Output:  $output_dir"
    echo "Profile: $profile_name"
    echo "Files:   $total"
    echo

    if (( total == 0 )); then
        echo "No supported video files found."
        return 0
    fi

    local file
    local filename
    local stem
    local output
    local vcodec
    local acodec
    local current=0

    for file in "${files[@]}"; do
        ((current++))

        filename="${file##*/}"
        stem="${filename%.*}"

        # Prevent duplicated suffixes
        stem="${stem%_resolve}"
        stem="${stem%_proxy}"

        output="$output_dir/${stem}${suffix}.mov"

        echo "[$current/$total] $filename"

        # Detect video codec
        vcodec="$(
            ffprobe \
                -v error \
                -select_streams v:0 \
                -show_entries stream=codec_name \
                -of default=nw=1:nk=1 \
                "$file" \
                </dev/null 2>/dev/null
        )"

        # Detect audio codec
        acodec="$(
            ffprobe \
                -v error \
                -select_streams a:0 \
                -show_entries stream=codec_name \
                -of default=nw=1:nk=1 \
                "$file" \
                </dev/null 2>/dev/null
        )"

        if [[ -z "$vcodec" ]]; then
            echo "  [FAILED] No video stream detected."
            ((failed++))
            echo
            continue
        fi

        # Skip Resolve-friendly intermediates in SQ mode
        if [[ "$mode" == "sq" ]] &&
           [[ "$vcodec" == "dnxhd" || "$vcodec" == "prores" ]] &&
           { [[ -z "$acodec" ]] || [[ "$acodec" == pcm_* ]]; }; then
            echo "  [SKIP] Already Resolve-friendly ($vcodec${acodec:+ / $acodec})."
            ((skipped++))
            echo
            continue
        fi

        if [[ -f "$output" ]]; then
            echo "  [SKIP] Output already exists."
            ((skipped++))
            echo
            continue
        fi

        echo "  Video: ${vcodec} -> $profile_name"

        if [[ -n "$acodec" ]]; then
            echo "  Audio: $acodec -> PCM 48 kHz"
        else
            echo "  Audio: none"
        fi

        if ffmpeg \
            -nostdin \
            -hide_banner \
            -loglevel warning \
            -stats \
            -i "$file" \
            -map 0:v:0 \
            -map 0:a:0? \
            -map_metadata 0 \
            -map_chapters 0 \
            -c:v dnxhd \
            -profile:v "$profile" \
            -pix_fmt yuv422p \
            -c:a pcm_s16le \
            -ar 48000 \
            -movflags +faststart \
            -threads 0 \
            "$output"
        then
            echo "  [OK] ${output##*/}"
            ((converted++))
        else
            echo "  [FAILED] Conversion error."
            rm -f "$output"
            ((failed++))
        fi

        echo
    done

    echo "Finished."
    echo "Total:     $total"
    echo "Converted: $converted"
    echo "Skipped:   $skipped"
    echo "Failed:    $failed"
    echo "Output:    $output_dir"

    (( failed == 0 ))
}

flameshot-focused() {
    local x y

    # Guardar posição atual do cursor
    read -r x y < <(hyprctl cursorpos | tr -d ',')

    # Abrir Flameshot
    flameshot gui &

    # Esperar que o Flameshot apareça
    for _ in {1..20}; do
        if [[ "$(hyprctl activewindow -j | jq -r '.class')" == "flameshot" ]]; then
            break
        fi
        sleep 0.05
    done

    # Restaurar cursor à posição original
    hyprctl dispatch "hl.dsp.cursor.move({ x = $x, y = $y })"
}