
# desired options

setopt NO_CASE_GLOB              #  case-insensitive globbing
setopt    CDABLE_VARS            #  auto-prefix cd-dir with `~`
setopt NO_CLOBBER                #  to over-write file
setopt    CORRECT                #  try to correct spelling of commands
setopt    GLOB_STAR_SHORT        #  `**`&`***` mean `**/*`&`***/*`
setopt    HASH_EXECUTABLES_ONLY  #  can slow down hashing
setopt    HIST_IGNORE_SPACE      #  don't record lines starting with space
setopt    HIST_REDUCE_BLANKS     #  remove superfluous blanks
setopt    MULTIOS                #  allow multiple redirections
setopt    NUMERIC_GLOB_SORT      #  sort glob results numerically

# these options are already set by z4h
# I'm including them here so I remember my prefrerences
# in case I move on from z4h

setopt    AUTO_CD                 #  cd to a directory without typing cd
setopt    AUTO_PUSHD 	          #  pushd to dir when cd to it
setopt    C_BASES 	          #  allow 0x for hex, 0 for octal
setopt    EXTENDED_GLOB           #  use extended globbing
setopt    EXTENDED_HISTORY        #  add timestamps to history
setopt NO_FLOW_CONTROL            #  disable flow control (Ctrl-S/Ctrl-Q)
setopt    HIST_EXPIRE_DUPS_FIRST  #  expire duplicate entries first
setopt    HIST_FCNTL_LOCK         #  Use modern file-locking for history
setopt    HIST_FINDNODUPS         #  don't search for duplicates in history
setopt    HIST_IGNOREDUPS         #  don't record duplicate entries in history
setopt    HIST_IGNORE_SPACE       #  don't record lines starting with space
setopt    HIST_NO_FUNCTIONS       #  don't record function definitions
setopt    HIST_REDUCE_BLANKS      #  remove blank lines from history
setopt    HIST_SAVE_NO_DUPS       #  don't write duplicate to the history file
setopt    HIST_VERIFY             #  give a change to edit recalled command
setopt    INTERACTIVE_COMMENTS    #  allow comments in interactive shell
setopt    SHARE_HISTORY           #  sync history between concurrent sessions
