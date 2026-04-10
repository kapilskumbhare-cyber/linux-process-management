# Zombie Process

## What Happened

Was going through running processes just to understand what's active on my system. While scanning `ps aux` output I noticed two processes with state `Z` — never seen that before.

```bash
ps aux | grep Z
```

Output showed something like `[worker] <defunct>`. Looked weird. Tried to kill them:

```bash
kill -9 5102
```

Nothing happened. Process was still there. That's when I realized something different is going on here.

---

## What I Found Out

Did some reading. Turns out a zombie process is one that has already finished running but is still showing up in the process table because its parent process never bothered to collect its exit status.

It's not really alive — it's already dead. That's why kill doesn't work on it. You can't kill something that's already dead.

The actual fix is to deal with the **parent process**, not the zombie.

---

## What I Did

Found the parent PID of the zombie:

```bash
ps -eo pid,ppid,stat,cmd | grep Z
```

Both zombies had the same parent — PID `4900`. Checked what that was:

```bash
ps -p 4900 -o pid,cmd
```

It was `job_runner.py` — another script I had running. It was spawning child processes but never waiting for them to finish, so the children kept piling up as zombies.

First tried sending SIGCHLD to the parent, which tells it to go collect its dead children:

```bash
kill -SIGCHLD 4900
```

Checked again. Zombies were still there — the script wasn't handling the signal. So I killed the parent:

```bash
kill -9 4900
```

After that, both zombies disappeared on their own. The OS cleaned them up once the parent was gone.

---

## What Was Actually Wrong

The Python script was using `os.fork()` to spawn workers but never calling `os.waitpid()`. So every time a child process finished, it just sat there as a zombie waiting for the parent to acknowledge it. Parent never did.

---

## What I Learned

- You cannot kill a zombie directly. It's already dead — kill has nothing to target.
- The fix is always in the parent process.
- A couple of zombies are mostly harmless. But if they keep accumulating it means something is broken in how the parent is managing child processes.
- SIGCHLD is the right first step — only kill the parent if it ignores that.
- This made me actually understand what "process lifecycle" means, not just memorize the word.
