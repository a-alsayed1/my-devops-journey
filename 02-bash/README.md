# Bash

Scripts I wrote while learning Bash.

## Battle Arena

Eight short challenges from CoderCo, each practising one thing.

| Script | What it does | What I practised |
|---|---|---|
| [level1.sh](labs/battle-arena/level1.sh) | Makes a folder with three files in it | Files and folders |
| [level2.sh](labs/battle-arena/level2.sh) | Counts from 1 to 10 | Variables and loops |
| [level3.sh](labs/battle-arena/level3.sh) | Checks if a file exists | `if` and `else` |
| [level4.sh](labs/battle-arena/level4.sh) | Copies all `.txt` files into a backup folder | Wildcards |
| [level5.sh](labs/battle-arena/level5.sh) | Makes folders and files, then moves one to an archive | Putting it all together |
| [level6.sh](labs/battle-arena/level6.sh) | Counts the lines in a file you choose | Arguments |
| [level7.sh](labs/battle-arena/level7.sh) | Lists files from smallest to largest | Sorting |
| [level8.sh](labs/battle-arena/level8.sh) | Finds which log files contain a word | Searching with `grep` |

To run one:

```bash
cd labs/battle-arena
bash level8.sh ERROR
```

## My own script

[greet.sh](../greet.sh) asks for your name and says hello. If you leave it blank, it tells you the name isn't valid.
