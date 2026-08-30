# ARM moved the pre-v24 history of ComputeLibrary off main onto the
# archived-releases branch, so SRCREV aabef6c0 (tag v22.08) is no longer
# reachable from the branch the recipe names and bitbake's "is this revision on
# the branch" check fails.  The commit itself is unchanged.
SRCBRANCH = "archived-releases"
