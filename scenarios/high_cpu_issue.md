High CPU Usage Issue
What Happened
I was working on my system and noticed everything started feeling sluggish. Terminal was lagging, browser was slow, even simple commands were taking time. First thought was maybe too many tabs open, but closing them didn't help.
So I ran top to see what's going on.
bashtop
One process was sitting at 95% CPU and had been there for a while. That's not normal. A process shouldn't be hogging that much CPU continuously unless something is stuck or looping.

What I Did
First I wanted to get more details on that process:
bashps aux --sort=-%cpu | head -10
Saw it was a Python script — data_sync.py. I had written this script earlier to sync some data in the background. Clearly something went wrong with it.
Checked who the parent was:
bashps -eo pid,ppid,cmd --sort=-%cpu | head -5
Parent was systemd (PID 1), so this was running as a background service. Not something I could just ignore — it would restart on its own if I didn't handle it properly.

How I Fixed It
Tried graceful kill first:
bashkill -15 4821
Waited a few seconds. Process was still there. So went with force kill:
bashkill -9 4821
That did it. CPU dropped back to normal almost immediately. System felt responsive again.
Then restarted the service properly:
bashsystemctl restart data_sync

What Was Actually Wrong
Went back and read the script. Found a while True loop that had no break condition when the API it was calling returned an unexpected response. So the script just kept running forever, calling the API in a loop, burning CPU.
Fixed it by adding a retry limit and a try-except block so it fails cleanly instead of looping forever.

What I Learned

kill -15 should always be tried before kill -9. Force killing can sometimes cause data loss or leave files in a bad state.
A process at 95% CPU for 10+ minutes is almost always a bug, not normal load.
Always check the parent PID before killing — if it's a systemd service, it'll just restart unless you stop the service too.
Reading your own script after something breaks is humbling. The bug was obvious in hindsight.
