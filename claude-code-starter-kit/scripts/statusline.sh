#!/bin/bash

# Read JSON from stdin
input=$(cat)

# ANSI colors
reset="\033[0m"
dim="\033[2m"
cyan="\033[36m"
magenta="\033[35m"
yellow="\033[33m"
green="\033[32m"
red="\033[31m"

# Model
model_name=$(echo "$input" | jq -r '.model.display_name // "unknown"')
model="${dim}Model:${reset} ${cyan}${model_name}${reset}"

# Context Usage
pct=$(echo "$input" | jq -r '.context_window.used_percentage // 0')
pct=$(printf "%.1f" "$pct")

if (( $(echo "$pct < 50" | bc -l) )); then
    pct_color=$green
elif (( $(echo "$pct < 75" | bc -l) )); then
    pct_color=$yellow
else
    pct_color=$red
fi
context="${dim}Context Usage:${reset} ${pct_color}${pct}%${reset}"

# Branch
cwd=$(echo "$input" | jq -r '.workspace.current_dir // ""')
[ -z "$cwd" ] && cwd=$(pwd)

branch_label="Branch:"
branch_value="No repo"
unpushed=""

if [ -d "$cwd/.git" ]; then
    branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short HEAD 2>/dev/null)
    if [ -n "$branch" ]; then
        branch_value=$branch
        if ! git -C "$cwd" --no-optional-locks branch -r 2>/dev/null | grep -q "origin/$branch"; then
            branch_label="Worktree:"
        else
            count=$(git -C "$cwd" --no-optional-locks rev-list --count "origin/$branch..HEAD" 2>/dev/null)
            [ "$count" -gt 0 ] 2>/dev/null && unpushed=" ${cyan}↑${count}${reset}"
        fi
    fi
fi
branch_display="${dim}${branch_label}${reset} ${yellow}${branch_value}${reset}${unpushed}"

# Project
project_name=$(basename "$cwd")
project="${dim}Project:${reset} ${magenta}${project_name}${reset}"

# Output
echo -e "${model} | ${context} | ${branch_display} | ${project}"
