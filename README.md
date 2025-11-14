# PhantomRuns
This is a stack being made for ticket 7682 in Pylon

This policy should also be attached to the stack. 

Recreation steps as I and chatgpt see them :P !
- Create a branch for PR to Main
- Make a change on that branch, push, and create PR. 
- Create the stack 
    - This repository
    - Tracked branch will need to be the PR branch. 
    - Make sure the project root includes the files you are changing 
- Attach policy to stack
- Trigger a new commit once the stack exists.
- Observe results
    - UI 
        - Not visible under tracked runs (policy blocks tracked runs).
        - Not visibile under PR runs (stack follows PR brach).


policy!
# GIT_PUSH policy to allow only propose runs on PRs
# This policy is intended to be use for stacks that never run tracked runs (ephemeral stacks)

package spacelift

import future.keywords.in

# Helper function to normalize paths by removing leading slashes
normalize_path(path) = trim(path, "/")


# Plan when watched files change on PR
propose {
    affected_files_pr
}

# Don't run when none of the watched files have any changes
ignore  {
    not affected_files_push
    not affected_files_pr
}

# [Push Event] Check if files inside Stack's ProjectRoot have been modified
affected_files_push {
    filepath := input.push.affected_files[_]
    startswith(normalize_path(filepath), normalize_path(input.stack.project_root))
}

# [Push Event] Check if files inside Stack's AdditionalProjectGlobs have been modified
affected_files_push {
    filepath := input.push.affected_files[_]
    glob_pattern := input.stack.additional_project_globs[_]
    glob.match(glob_pattern, ["/"], normalize_path(filepath))
}

# [PR Event] Check if files inside Stack's ProjectRoot have been modified
affected_files_pr {
    filepath := input.pull_request.diff[_]
    startswith(normalize_path(filepath), normalize_path(input.stack.project_root))
}

# [PR Event] Check if files inside Stack's AdditionalProjectGlobs have been modified
affected_files_pr {
    filepath := input.pull_request.diff[_]
    glob_pattern := input.stack.additional_project_globs[_]
    glob.match(glob_pattern, ["/"], normalize_path(filepath))
}

"Making a change to test" 

This line is a change I want to merge into PR branch, branch built from PR.

One more test