#!/bin/bash

# Opens a new tab running nvim, in the focused pane's folder

CWD="${HERDR_ACTIVE_PANE_CWD:-$PWD}"
PANE=$(herdr tab create --cwd "$CWD" --focus | jq -r ".result.root_pane.pane_id")
herdr pane run "$PANE" nvim
