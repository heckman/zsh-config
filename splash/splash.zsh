(){
	# uses font in $config_dir with name of host(.flf)
	# or one of the presets in $font_dir
	# depending on the length of the hostname

	zmodload -F zsh/datetime b:strftime p:EPOCHSECONDS 2>/dev/null

	local config_dir=$HOME/.config/figlet
	local font_dir=$HOME/.local/share/figlet
	local font_file_short="$font_dir/DOS Rebel.flf"
	local font_file_long="$font_dir/ANSI Shadow.flf"
	local sep=' · '
	local info_color=248

	local max_cols=60
	# Balanced mid-tone 256-color rainbow palette
	local colors=(160 166 172 178 142 106 70 35 36 37 31 32 26 62 98 134 163 162)
	local num_colors=${#colors}

	# Clamp content width to 60 columns
	local eff_cols=$(( COLUMNS < max_cols ? COLUMNS : max_cols ))


	# 1. Cache the static figlet banner per hostname, font & width (with trailing whitespace stripped)
	local host="${(%):-%m}"
	host="${host%-<->}"

	local font_file
	if [[ -f $config_dir/$host.flf ]] {
		font_file=$config_dir/$host.flf
	} elif (( ${#host} < 5 )) {
		font_file=$font_file_short
	} else {
		font_file=$font_file_long
	}

	local font_tag="${font_file:t:r}"
	local cache_file="${XDG_CACHE_HOME:-$HOME/.cache}/zsh_banner_${host}_${font_tag}_${max_cols}"
	local banner
	if [[ -r "$cache_file" ]]; then
		banner="$(<"$cache_file")"
	else
		mkdir -p "${cache_file:h}"
		banner="$(figlet -w "$max_cols" -f "$font_file" "$host")"
		# Strip trailing spaces from every line so centering uses true visual width
		local -a raw_lines=( "${(@f)banner}" )
		raw_lines=( "${raw_lines[@]%%[[:space:]]##}" )
		banner="${(F)raw_lines}"
		print -r -- "$banner" > "$cache_file"
	fi

	# 2. Pure-Zsh cursor positioning
	local top_margin=$(( (LINES - 11) * 55 / 144 ))
	(( top_margin < 0 )) && top_margin=0
	printf '\e[%d;1H' $(( top_margin + 1 ))

	# 3. Pure-Zsh diagonal rainbow renderer (centered across full COLUMNS)
	local -a banner_lines=( "${(@f)banner}" )
	local max_len=0 line trimmed
	for line in "${banner_lines[@]}"; do
		trimmed="${line%"${line##*[![:space:]]}"}"
		(( ${#trimmed} > max_len )) && max_len=${#trimmed}
	done
	local pad=$(( (COLUMNS - max_len) / 2 ))
	(( pad < 0 )) && pad=0

	local out="" pad_str=""
	(( pad > 0 )) && printf -v pad_str "%${pad}s" ""

	local row=1 col ch idx
	for line in "${banner_lines[@]}"; do
		trimmed="${line%"${line##*[![:space:]]}"}"
		out+="$pad_str"
		for (( col = 1; col <= ${#trimmed}; col++ )); do
			ch="${trimmed[col]}"
			if [[ "$ch" == " " || "$ch" == $'\t' ]]; then
				out+="$ch"
			else
				idx=$(( ((col + row * 4) / 2) % num_colors + 1 ))
				out+=$'\e[38;5;'${colors[idx]}'m'${ch}
			fi
		done
		out+=$'\e[0m\n'
		(( row++ ))
	done
	print -rn -- "$out"


	# 3.5 Machine type

	local machine_str=$OSTYPE # fallback
	if [[ -r /System/Library/CoreServices/SystemVersion.plist ]] {
		# macOS
		machine_str="MacOS ${${$(</System/Library/CoreServices/SystemVersion.plist)#*ProductVersion</key>*<string>}%%</string>*}"
	} elif [[ -r /etc/os-release ]] {
		# Linux, BSD
		for line ( "${(@f)$(< /etc/os-release)}" ) {
			if [[ "$line" == PRETTY_NAME=* ]] {
				machine_str="${(Q)${line#PRETTY_NAME=}}"
				break
			}
		}
	}
	machine_str="$machine_str ($CPUTYPE)"


	# 4. Fast System Stats (Uptime, Mem %, Swap % [if enabled], Load %, Other Users)
	local up_str="" disk_str="" mem_str="" swap_str="" cpu_str="" users_str="" time_str=""
	strftime -s time_str '%H:%M %A %d %B %Y' $EPOCHSECONDS

	# --- Disk (/) via single df call ---
	local -a df_out=( ${=${(f)"$(df -k / 2>/dev/null)"}[2]} )
	(( ${#df_out} >= 5 )) && disk_str="Disk $((100-100*df_out[4]/df_out[2]))%"


	if [[ -r /proc/meminfo ]]; then
		# --- LINUX: Zero-fork reads ---
		local -a up_parts=( $(</proc/uptime) )
		local secs=${up_parts[1]%.*}
		local days=$(( secs / 86400 )) hrs=$(( (secs % 86400) / 3600 )) mins=$(( (secs % 3600) / 60 ))
		up_str="up ${days:+$days days, }${hrs}h ${mins}m"

		# 1-minute load as % of logical CPU cores
		local -a load_parts=( $(</proc/loadavg) )
		local ncpu=0 load_pct=0
		if [[ -r /sys/devices/system/cpu/online ]]; then
			local online="$(</sys/devices/system/cpu/online)"
			online="${online//[[:space:]]/}"
			if [[ "$online" == *-* ]]; then
				ncpu=$(( ${online##*-} + 1 ))
			elif [[ -n "$online" ]]; then
				ncpu=1
			fi
		fi
		(( ncpu <= 0 )) && ncpu="$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null)"
		if (( ncpu > 0 )); then
			printf -v load_pct "%.0f" $(( load_parts[1] * 100.0 / ncpu ))
			cpu_str="Load ${load_pct}%"
		fi

		# Memory % and Swap % (only if SwapTotal > 0)
		local meminfo="$(</proc/meminfo)"
		local mem_tot=${${(M)${(f)meminfo}:#MemTotal:*}//[^0-9]/}
		local mem_avail=${${(M)${(f)meminfo}:#MemAvailable:*}//[^0-9]/}
		local mem_pct=$(( (mem_tot - mem_avail) * 100 / mem_tot ))
		mem_str="Mem ${mem_pct}%"

		local swap_tot=${${(M)${(f)meminfo}:#SwapTotal:*}//[^0-9]/}
		local swap_free=${${(M)${(f)meminfo}:#SwapFree:*}//[^0-9]/}
		if (( swap_tot > 0 )); then
			local swap_pct=$(( (swap_tot - swap_free) * 100 / swap_tot ))
			swap_str="Swap ${swap_pct}%"
		fi
	else
		# --- macOS / BSD ---
		up_str="$(uptime)"
		local load_raw="${up_str##*load averages: }"
		up_str="up${up_str##*up}"
		up_str="${up_str%%, [0-9]# user*}"
		up_str="${${up_str//:/h }// 0/ }m"
		up_str="${up_str// ##/ }"
		local load_1m="${load_raw%% *}"
		local ncpu=$(sysctl -n hw.ncpu 2>/dev/null)
		local load_pct=0
		if (( ncpu > 0 )); then
			printf -v load_pct "%.0f" $(( load_1m * 100.0 / ncpu ))
			cpu_str="Load ${load_pct}%"
		fi

		local mem_tot_bytes=$(sysctl -n hw.memsize 2>/dev/null)
		local vm="$(vm_stat 2>/dev/null)"
		if [[ -n "$mem_tot_bytes" && -n "$vm" ]]; then
			local page_size=${${(M)${(f)vm}:#*page size of*}//[^0-9]/}
			local active=${${(M)${(f)vm}:#Pages active:*}//[^0-9]/}
			local wired=${${(M)${(f)vm}:#Pages wired down:*}//[^0-9]/}
			local compressed=${${(M)${(f)vm}:#Pages occupied by compressor:*}//[^0-9]/}
			local used_bytes=$(( (active + wired + compressed) * page_size ))
			local mem_pct=$(( used_bytes * 100 / mem_tot_bytes ))
			mem_str="Mem ${mem_pct}%"
		fi

		# Swap % via sysctl vm.swapusage (only if total > 0)
		local swap_raw=$(sysctl -n vm.swapusage 2>/dev/null)
		local swap_tot=${${swap_raw#*total = }%%M*}
		local swap_used=${${swap_raw#*used = }%%M*}
		if (( ${swap_tot%.*} > 0 )); then
			local swap_pct=$(( ${swap_used%.*} * 100 / ${swap_tot%.*} ))
			swap_str="Swap ${swap_pct}%"
		fi
	fi

	# Build stats line dynamically (omits Swap cleanly when disabled)
	local -a stats=()
	[[ -n "$disk_str" ]] && stats+=( "$disk_str" )
	[[ -n "$mem_str"  ]] && stats+=( "$mem_str" )
	[[ -n "$swap_str" ]] && stats+=( "$swap_str" )
	[[ -n "$cpu_str"  ]] && stats+=( "$cpu_str" )
	local stats_line="${(pj:$sep:)stats}"

	# --- Other logged-in users (unique usernames, omitting current user) ---
	local -a all_users=( ${(u)${(@f)"$(who 2>/dev/null)"}%% *} )
	local -a other_users=( ${all_users:#$USERNAME} )
	local -a user_lines=()

	if (( ${#other_users} > 0 )); then
		# 1. Find the length of the longest username and add 4 spaces for column padding
		local -i max_len=0
		for u in $other_users; do
			(( ${#u} > max_len )) && max_len=${#u}
		done
		local -i col_w=$(( max_len + 4 ))

		# 2. Loop 3 items at a time and append each formatted row to the array
		local -i i=1
		local row=""
		while (( i <= ${#other_users} )); do
			printf -v row "%-${col_w}s%-${col_w}s%s" \
			"${other_users[i]}" \
			"${other_users[i+1]}" \
			"${other_users[i+2]}"

			# Trim trailing spaces so your later centering logic measures the true line width
			user_lines+=( "${row%% #}" )
			(( i += 3 ))
		done
	fi
	# 5. Render Centered Info Blocks
	local -a blocks=(
		# $'\e[2A'
		""
		""
		# "$time_str"
		# ""
		"$machine_str$sep$up_str"
		"$stats_line"
	)
	[[ -n "$user_lines" ]] && blocks+=( "" "" "~~~ also logged in ~~~" ""  $user_lines )

	local block
	for block in "${blocks[@]}"; do
		(( ${#block} > eff_cols )) && block="${block:0:$eff_cols}"
		pad=$(( (COLUMNS - ${#block}) / 2 ))
		(( pad < 0 )) && pad=0
		printf '\e[38;5;%sm%*s%s\n' "$info_color" $pad "" "$block"
	done

	# Move cursor to bottom
	printf '\e[%d;1H' "$LINES"
}
