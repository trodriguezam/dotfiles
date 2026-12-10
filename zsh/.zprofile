# Login shells only. Runs after /etc/zprofile, whose path_helper rebuilds PATH
# with the system directories first. Put ours back in front.
path=($path_first $path)
