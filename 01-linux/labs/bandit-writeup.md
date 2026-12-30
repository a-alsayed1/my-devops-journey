# Lab: OverTheWire Bandit

Passwords are hidden, because the game asks players not to publish them.

## Level 0 → Level 1

### Objective
Log in to the Bandit server over SSH and find the password for level 1.

### Commands Used
```bash
ssh bandit0@bandit.labs.overthewire.org -p 2220
ls -l
cat readme
```

### Output
The readme file contained the password for the next level:

```
The password you are looking for is: ********
```

### Explanation
- `ssh bandit0@bandit.labs.overthewire.org -p 2220` connects to the game server as the user `bandit0`. `-p 2220` is the port, because Bandit doesn't use the standard SSH port.
- `ls -l` lists the files in the current directory in long format, showing permissions, owner and size. It showed one file, `readme`.
- `cat readme` prints the contents of that file.

### Challenges
None on this level.

### What I Learned
SSH needs a username, a host and a port, and `ls` followed by `cat` is the basic way to find and read a file.

**Password:** ********

## Level 1 → Level 2

### Objective
Read the password from a file whose name is a single dash, `-`.

### Commands Used
```bash
pwd
ls -l
cat ./-
```

### Output
```
-rw-r----- 1 bandit2 bandit1 33 Oct 25 13:37 -
********
```

### Explanation
- `pwd` confirmed I was in `/home/bandit1`.
- `ls -l` showed one file, named `-`.
- `cat ./-` prints the file. The `./` means "in the current directory", which turns the name into a path. Without it, `cat -` treats a lone dash as "read from standard input", so it waits for typing and prints it back.

### Challenges
On my first attempt, `cat -` just echoed back what I typed, until I used `./-`.

### What I Learned
A filename that starts with a dash can be mistaken for an option, and `./` in front of it makes the shell treat it as a path instead.

**Password:** ********

## Level 2 → Level 3

### Objective
Read the password from a file called `--spaces in this filename--`.

### Commands Used
```bash
pwd
ls -l
cat ./"--spaces in this filename--"
```

### Output
```
-rw-r----- 1 bandit3 bandit2 33 Oct 25 13:37 --spaces in this filename--
********
```

### Explanation
- `pwd` confirmed I was in `/home/bandit2`.
- `ls -l` showed one file whose name starts with dashes and contains spaces.
- `cat ./"--spaces in this filename--"` prints it. The quotes keep the name together as one argument despite the spaces. The `./` stops `cat` treating the leading `--` as an option.

### Challenges
The name had two problems at once: spaces, which split it into several words, and leading dashes, which look like options. It needed both quotes and `./`.

### What I Learned
Quote filenames with spaces, and put `./` in front of names that start with a dash.

**Password:** ********

## Level 3 → Level 4

### Objective
Find the password in a hidden file inside the `inhere` directory.

### Commands Used
```bash
pwd
ls
cd inhere
ls -a
cat ./...Hiding-From-You
```

### Output
```
.  ..  ...Hiding-From-You
********
```

### Explanation
- `pwd` confirmed I was in `/home/bandit3`, and `ls` showed one directory, `inhere`.
- `cd inhere` moved into it. A plain `ls` there shows nothing, because the file is hidden.
- `ls -a` shows all files, including hidden ones whose names start with a dot. It revealed `...Hiding-From-You`.
- `cat ./...Hiding-From-You` prints the file. The `./` is the safe way to name a file that starts with dots.

### Challenges
The file doesn't show up in a normal `ls`, so I needed the `-a` flag to see it.

### What I Learned
Files starting with `.` are hidden, and `ls -a` reveals them.

**Password:** ********

## Level 4 → Level 5

### Objective
Find the one human-readable file among ten files in the `inhere` directory.

### Commands Used
```bash
pwd
ls -l
cd inhere
ls -l
file ./*
cat ./-file07
```

### Output
```
./-file00: data
./-file01: data
./-file02: Non-ISO extended-ASCII text, with NEL line terminators, with escape sequences
./-file03: data
./-file04: data
./-file05: data
./-file06: data
./-file07: ASCII text
./-file08: data
./-file09: Non-ISO extended-ASCII text, with no line terminators
********
```

### Explanation
- `cd inhere` moved into the directory holding `-file00` to `-file09`.
- `ls -l` showed ten files that all had the same size (33 bytes), so size and permissions couldn't tell them apart.
- `file ./*` checks every file at once and reports the type of content in each. The `./` stops the leading `-` being read as an option.
- Only `-file07` was plain `ASCII text`, so it was the human-readable one. The others were binary `data` or odd encodings.
- `cat ./-file07` printed the password.

### Challenges
`ls` only shows names and sizes, so it couldn't help. I also ran `ls *` and got an error, because `*` expanded to names starting with `-`, which were treated as options. I typed `cat ./file07` and left out the dash, so it said no such file. The real name is `-file07`.

### What I Learned
The `file` command tells you what type of data a file contains, regardless of its name or extension. Leading dashes need `./`, and the wildcard `./*` runs a command on every file in a directory.

**Password:** ********

## Level 5 → Level 6

### Objective
Find the password file somewhere inside the `inhere` directory tree. The file is human-readable, exactly 1033 bytes in size, and not executable.

### Commands Used
```bash
pwd
ls
cd inhere
ls -l
find -size 1033c
cd ./maybehere07
ls -l
ls -a
cat ./.file2
```

### Output
```
./maybehere07/.file2
********
```

### Explanation
- `ls -l` in `inhere` showed 20 directories, `maybehere00` to `maybehere19`. Checking each one by hand would be slow.
- `find -size 1033c` searches the current directory and everything below it for files of exactly 1033 bytes. The `c` means bytes. It found one match: `./maybehere07/.file2`.
- `ls -l` inside `maybehere07` showed files of other sizes, so the match wasn't visible. `ls -a` revealed the hidden files starting with a dot.
- `cat ./.file2` printed the password. The `./` is a safe habit for names that start with a dot or dash.

### Challenges
- My first `find` attempt was wrong: `find size -1033c` gave `unknown predicate`. The right form is `find -size 1033c`, with `-size` as an option and the value after it.
- `man find /bytes` didn't search the manual. Inside `man`, you press `/` and then type the word.
- I tried `.file02`, `./file02` and `./-file02`, but the real name is `.file2`. I also ran `cat ./-file2` first. That printed a different, larger file, not the password.

### What I Learned
`find -size` locates files by exact size, and the `c` suffix means bytes. Hidden files start with a dot and only show with `ls -a`. Read names carefully, and search a man page by pressing `/` inside it.

**Password:** ********

## Level 6 → Level 7

### Objective
Find the password file somewhere on the whole server. It is owned by user `bandit7`, owned by group `bandit6`, and 33 bytes in size.

### Commands Used
```bash
pwd
ls -l
man find
find / -user bandit7 -group bandit6 -size 33c
find / -user bandit7 -group bandit6 -size 33c 2>/dev/null
cat /var/lib/dpkg/info/bandit7.password
```

### Output
```
/var/lib/dpkg/info/bandit7.password
********
```

### Explanation
- My home directory was empty (`ls -l` showed `total 0`), so the file had to be elsewhere on the server.
- `find /` searches from the root of the file system, so it covers every directory.
- `-user bandit7`, `-group bandit6` and `-size 33c` are three conditions. `find` only prints files that match all of them. The `c` means bytes.
- The first run buried the answer under many `Permission denied` errors from folders I'm not allowed to read.
- Adding `2>/dev/null` sends the error messages (standard error) to `/dev/null`, so only the match was printed: `/var/lib/dpkg/info/bandit7.password`.
- `cat` on that full path printed the password.

### Challenges
- I first ran `find /-user bandit7/-group bandit6/-size 33c`. That treated the slashes as part of the names and gave `No such file or directory`. Each option and value needs a space around it.
- My first `find / ...` run printed over 100 lines of `Permission denied`, with the real result hidden in the middle.

### What I Learned
`find` can combine owner, group and size conditions and search the entire server from `/`. `2>/dev/null` hides error messages so the result stands out. Options and values on the command line need spaces between them.

**Password:** ********

## Level 7 → Level 8

### Objective
Find the password in `data.txt`. It is stored on the same line as the word "millionth".

### Commands Used
```bash
pwd
ls -l
grep millionth data.txt
```

### Output
```
millionth	********
```

### Explanation
- `ls -l` showed one file, `data.txt`, about 4 MB in size. That is far too big to read through by eye.
- `grep millionth data.txt` searches the file and prints only the lines containing the word `millionth`. The password sits next to it on that line.

### Challenges
None on this level. The file was too large to scroll through, so I needed a search command to find the one line.

### What I Learned
`grep` finds lines containing a word in a file, which is much faster than reading a large file with `cat`.

**Password:** ********

## Level 8 → Level 9

### Objective
Find the password in `data.txt`. It is the only line of text that occurs exactly once.

### Commands Used
```bash
pwd
ls -l
man uniq
sort data.txt | uniq -u
```

### Output
```
********
```

### Explanation
- `ls -l` showed `data.txt`, about 33 KB, which is too long to read by eye.
- `sort data.txt` puts the lines in order, so identical lines sit next to each other. `uniq` only compares neighbouring lines, so it needs this first.
- The pipe `|` passes the sorted output into the next command.
- `uniq -u` prints only the lines that are not repeated. In `man uniq`, `-u, --unique` means "only print unique lines". Only one line in the file appears once, and that line is the password.

### Challenges
- `cat data.txt` printed the whole file, which was far too long to be useful.
- I tried `cat data.txt | --unique` and `cat data.txt | -u`, but both gave `command not found`. After a pipe, the next word must be a command, and the option goes after it.
- I ran `sort data.txt | uniq head` by mistake. `uniq` treated `head` as a filename, so it said it couldn't open it.

### What I Learned
Pipes join commands together, so `sort | uniq -u` finds the one line that isn't repeated. `uniq` needs sorted input, and an option always goes after its command, never on its own.

**Password:** ********

## Level 9 → Level 10

### Objective
Find the password in `data.txt`. It is in one of the few human-readable strings in the file, preceded by several `=` characters.

### Commands Used
```bash
ls -l
grep = data.txt
strings data.txt
strings data.txt | grep ==
```

### Output
```
grep: data.txt: binary file matches
```
Then, with the filter:
```
========== the
==T]
========== password
========== is
========== ********
```

### Explanation
- `ls -l` showed `data.txt`, about 19 KB. It is mostly binary data, not plain text.
- `grep = data.txt` only said `binary file matches`. `grep` won't print binary lines to the screen.
- `strings data.txt` pulls out only the human-readable text, but it still printed hundreds of lines of noise. The password was visible in the middle: `the password is …`.
- `strings data.txt | grep ==` pipes the readable text into `grep`, which keeps only lines containing two or more `=` in a row. That cuts the output down to five lines, and the password is on the last one.
- I didn't need to know how many `=` signs there were. Searching for just `==` matches any line with at least that many.

### Challenges
- I first tried `find ./=`, which was the wrong command, and `grep '=' data.txt`, which hit the binary-file warning.
- Reading the password straight from `strings` felt like cheating. On a much larger file that wouldn't work, so filtering with `grep` is the proper way.

### What I Learned
`strings` extracts readable text from binary files. Piping it into `grep` finds the line you need even in a huge file. A short pattern like `==` is enough to match when you don't know the exact number of characters.

**Password:** ********

## Level 10 → Level 11

### Objective
Find the password in `data.txt`, which contains base64 encoded data.

### Commands Used
```bash
ls -l
man base64
cat data.txt | base64 -d
```

### Output
```
The password is ********
```

### Explanation
- `ls -l` showed `data.txt`, a tiny file of 69 bytes.
- Base64 is a way of writing data using only plain-text characters (`A–Z`, `a–z`, `0–9`, `+`, `/`, with `=` as padding). It is encoding, not encryption, so no key is needed to reverse it.
- `man base64` showed that `-d` (`--decode`) turns base64 back into the original text.
- `cat data.txt | base64 -d` sends the file's contents into `base64 -d` through a pipe, which decoded it into a readable sentence.

### Challenges
- I ran `base64 -d` on its own first. It had no file to read, so it waited for input and printed nothing.
- I wasn't sure whether a pipe was needed. `base64 -d data.txt` also works, because `base64` can read a file directly.

### What I Learned
Base64 is a way of representing data as text and is easy to reverse, so it should never be used to protect secrets. `base64 -d` decodes it, and a pipe can feed a file's contents into it.

**Password:** ********

## Level 11 → Level 12

### Objective
Find the password in `data.txt`, where all lowercase (a–z) and uppercase (A–Z) letters have been rotated by 13 positions.

### Commands Used
```bash
ls -l
cat data.txt
man tr
echo "Gur" | tr 'A-Za-z' 'N-ZA-Mn-za-m'
tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt
```

### Output
The scrambled file:
```
Gur cnffjbeq vf ********
```
The test on a short word printed `The`. The command on the file printed:
```
The password is ********
```

### Explanation
- `cat data.txt` showed text that looks like English words but with the letters swapped (`Gur cnffjbeq vf` instead of `The password is`).
- `base64 -d data.txt` failed with `invalid input`, so this wasn't base64.
- Every letter had moved 13 places along the alphabet. This is called ROT13. Applying it twice returns the original text, so the same shift decodes it.
- `tr` swaps characters one for one. `tr 'A-Za-z' 'N-ZA-Mn-za-m'` maps each letter in the first set to the matching letter in the second set. `A` becomes `N`, `B` becomes `O`, and so on. Letters near the end wrap round to the start, which is why the second set is written in four pieces: `N-Z` `A-M` `n-z` `a-m`.
- `< data.txt` feeds the file into `tr` as input. I tested the sets first with `echo "Gur" | tr ...`, which printed `The`.

### Challenges
- I tried `base64 -d` first because the previous level used it. The error showed it was a different encoding.
- My `tr` attempts had several mistakes: giving only one set, writing the range `N-M` backwards (a range must go forward, so it has to be split into `N-Z` and `A-M`), and leaving a quote unclosed, so the shell kept waiting at a `>` prompt until I pressed Ctrl+C.
- I pasted the scrambled text straight into the terminal, so the shell tried to run `Gur` as a command.
- I added `, data.txt` at the end, which `tr` read as an extra operand. `tr` takes input from `<`, not from a file name argument.

### What I Learned
`tr` translates characters from one set to another, and `<` gives it a file as input. ROT13 is a simple shift cipher that is its own inverse. Ranges in `tr` must go forward, so wrap-around needs two pieces. Quotes must be closed, and `Ctrl+C` gets you out of a stuck `>` prompt.

**Password:** ********
