#!/bin/bash
# Move apps to their default workspaces
aerospace list-windows --all --format '%{app-bundle-id}|%{window-id}' | while IFS='|' read -r app_id window_id; do
    case "$app_id" in
        com.superlogical.rex)
            aerospace move-node-to-workspace --window-id "$window_id" 1 ;;
        com.microsoft.VSCode|dev.zed.Zed|ai.flora.ivy*)
            aerospace move-node-to-workspace --window-id "$window_id" 2 ;;
        com.ardia.browser)
            aerospace move-node-to-workspace --window-id "$window_id" 3 ;;
        com.tinyspeck.slackmacgap)
            aerospace move-node-to-workspace --window-id "$window_id" 4 ;;
        *)
            aerospace move-node-to-workspace --window-id "$window_id" 5 ;;
    esac
done
