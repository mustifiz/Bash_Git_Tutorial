# 🐟 neue fische Data Science & AI Bootcamp: Week 1

> **Topic:** Command line (Bash) and version control (Git)
> **Goal:** Get comfortable working in the terminal: navigating the file system, handling files and archives, running scripts and tracking changes with Git.

---

## 📚 Table of Contents

- [What I Learned](#-what-i-learned)
- [Bash Exercises](#-bash-exercises)
  - [Exercise 1: Navigating Directories](#exercise-1-navigating-directories)
  - [Exercise 2: Reading & Writing Files](#exercise-2-reading--writing-files)
  - [Exercise 3: Creating, Copying & Deleting](#exercise-3-creating-copying--deleting)
  - [Exercise 4: Comparing, Searching & Running Python](#exercise-4-comparing-searching--running-python)
  - [Exercise 5: Unpacking Compressed Files](#exercise-5-unpacking-compressed-files)
  - [Exercise 6: Scripts & Splitting Text](#exercise-6-scripts--splitting-text)
- [Git Basics](#-git-basics)
- [Key Takeaways](#-key-takeaways)

---

## ✅ What I Learned

- Moving around the file system and inspecting files from the terminal
- Creating, copying, editing and deleting files and folders
- Using **wildcards** (`*`) to work with many files at once
- Comparing files with `diff` and searching their contents with `grep`
- Extracting `.zip`, `.tar` and `.gz` archives
- Running Bash and Python scripts
- Chaining commands with the **pipe** (`|`)
- Tracking changes with **Git**: `init`, `add`, `commit`, `log`, `restore`

---

## 🖥️ Bash Exercises

### Exercise 1: Navigating Directories

| Command | What it does |
|---|---|
| `ls` | Lists files and folders in the current directory |
| `cd folder` | Moves into a folder |
| `cd ..` | Moves up one level to the parent folder |
| `ls folder` | Lists a folder's contents without entering it |
| `ls -a` | Also shows hidden files (names starting with `.`) |
| `ls -l` | Long listing: permissions, owner, size and date |
| `pwd` | Prints the current directory path |
| `source program.sh` | Runs a Bash script in the current shell |

> 💡 `cd` only works on directories. `cd program.sh` returns *"not a directory"*.

### Exercise 2: Reading & Writing Files

| Command | What it does |
|---|---|
| `less file` | Reads a file page by page (`q` to quit) |
| `nano file` | Opens a terminal text editor and creates the file if it doesn't exist (`Ctrl+O` save, `Ctrl+X` exit) |
| `cat file` | Prints the whole file to the screen |

### Exercise 3: Creating, Copying & Deleting

| Command | What it does |
|---|---|
| `mkdir solution` | Creates a new folder |
| `cp part1/* solution/` | Copies all files from `part1` into `solution` |
| `ls -l solution/*` | Lists the files in a folder in long format |
| `rm data/*Y*` | Deletes every file whose name contains `Y` |

> 💡 `*` is a **wildcard** that matches any characters.
> ⚠️ `rm` deletes permanently. Files don't go to the Trash.

### Exercise 4: Comparing, Searching & Running Python

| Command | What it does |
|---|---|
| `diff file1 file2` | Shows the differences between two files (`<` first file, `>` second file) |
| `grep word *` | Searches every file in the folder for a word |
| `uv run file.py` | Runs a Python script with [uv](https://github.com/astral-sh/uv) |

### Exercise 5: Unpacking Compressed Files

| Command | What it does |
|---|---|
| `unzip file.zip` | Extracts a `.zip` archive |
| `tar -tf file.tar` | Lists a `.tar` archive's contents without extracting (`t` = list, `f` = file) |
| `tar -xf file.tar` | Extracts a `.tar` archive (`x` = extract) |
| `gunzip file.gz` | Decompresses a `.gz` file |

```
wrapped.zip ➜ wrapped.tar ➜ solution.txt.gz ➜ solution.txt
```

### Exercise 6: Scripts & Splitting Text

| Command | What it does |
|---|---|
| `echo $CODE` | Prints the value of the variable `CODE` |
| `cut -d'_' -f 5` | Splits text at `_` and keeps the 5th field |
| `\|` (pipe) | Sends one command's output into the next command |

```bash
CODE=A_S_D_F_G_H_J_K_L_Q_W_E_R_T_Z_U_I_O_P
echo $CODE | cut -d'_' -f 5    # ➜ G
```

---

## 🌱 Git Basics

| Command | What it does |
|---|---|
| `git init` | Turns a folder into a Git repository (creates the hidden `.git` folder) |
| `git status` | Shows changed, staged and untracked files |
| `git add file` | Stages a change for the next commit |
| `git commit -m "message"` | Saves the staged changes as a snapshot |
| `git log` | Shows the commit history |
| `git restore --staged file` | Unstages a file (undoes `git add`) |
| `git restore file` | Discards uncommitted changes in a file |
| `git push` | Uploads commits to GitHub |

### The Git workflow

```
 edit file  ──►  git add  ──►  git commit  ──►  git push
 (working        (staging       (local            (GitHub)
  directory)      area)          repository)
```

> 💡 Run `git status` after every step to see where your files are.

---

## 💡 Key Takeaways

1. **The terminal is fast.** Wildcards, pipes and small tools like `grep` and `cut` combine into powerful one-liners.
2. **Hidden files exist.** Use `ls -a` to see them; `.git` is one of them.
3. **`rm` is forever.** Check twice before deleting, especially with `-rf`.
4. **Git is local, GitHub is remote.** Git tracks history on your machine, and GitHub stores and shares it online.
5. **Small, clear commits.** A good commit message explains *what* changed and *why*.

---

<p align="center">
  Made during the <b>neue fische Data Science & AI Bootcamp</b> · Week 1
</p>
