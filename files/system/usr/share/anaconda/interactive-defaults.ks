# bazzite-custom: Anaconda installer defaults
#
# Goal: automatically clean the target disk before install (removes leftover
# partitions / Intel-RST / RAID metadata that caused the "device active" error),
# and auto-partition — while keeping the installer INTERACTIVE so the user still
# sees the summary and sets timezone + creates their account in the GUI.
#
# zerombr            : wipe any invalid/leftover disk labels (no prompt)
# clearpart --all    : remove ALL existing partitions on all disks
#   --initlabel      : initialize a fresh GPT label (fixes "device active")
# autopart           : let Anaconda lay out the default (btrfs) partitioning
zerombr
clearpart --all --initlabel
autopart
