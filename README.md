# Forward Deployed Engineer in 27 Days

This course takes complete beginners to the work of a forward deployed engineer (FDE). An FDE goes to a client, finds the real problem, builds a solution, puts it online and explains it in simple words.

The course opens in the [KGPractica](https://github.com/SOI-AD/KGPractica) app. Every day has a lesson with pictures that you can move, about ten tasks, and a checkpoint. The whole time, you build one product: **ClientDesk**, a system for repair tickets.

## The 27 days

| Days | What you learn |
|---|---|
| 1 to 7 | Python from the first line, files, errors, the terminal and Git. Day 7 is the first day with a client. |
| 8 to 14 | Classes, tests, SQL, databases and data cleaning. On day 14, two systems of a client disagree. |
| 15 to 21 | The web, Flask, APIs, security, Linux, Docker and releases. On day 21, you repair a broken release. |
| 22 to 25 | Language models, search in documents, agents, and tests for AI. |
| 26 and 27 | Working with clients, and the final: a new client, a live demo and a handover. |

Plan three to four hours for each day. The final needs about five hours.

## What you need

- **KGPractica 0.8.0 or newer.** Older versions cannot open the course, because it opens one day after the other.
- **Git.** It is already on your computer, because KGPractica needs it.
- **A GitHub account.** You also use it to send your work in KGPractica.

Install these programs before day 1. The first day checks them. If Docker makes trouble, you have time until day 20 to repair it:

| Program | First used | How |
|---|---|---|
| Python 3.12 or newer | Day 5 | Download it from <https://www.python.org/downloads/>. On Windows, tick **Add python.exe to PATH**. On Ubuntu, use `sudo apt install python3 python3-venv python3-pip`. Test it with `python --version` (Linux: `python3 --version`). |
| Visual Studio Code | Day 5 | Download it from <https://code.visualstudio.com/>. Any other code editor is also fine. |
| Docker Desktop (Windows) or Docker Engine (Linux) | Day 20 | Follow <https://docs.docker.com/get-started/get-docker/>. On Windows, it needs WSL 2, a new start of the computer, and at least 8 GB of memory. Test it with `docker run hello-world`. |

KGPractica downloads the Python packages for Flask once. After that, the tasks inside the app work without the internet. For the AI days, you need no key and no payment, because the tasks use small practice models.

## How the days open

- The first day opens when you start the course. After that, one day opens each day at 9:00 (Indian time). Sundays are free.
- A new day also needs the checkpoint of the day before.
- The app takes the time from GitHub. If somebody changes the clock of the computer to open a day early, the work for this day is cleared.

## For trainers

- **One start date for the whole class:** add `"start_date": "YYYY-MM-DD"` to `schedule` in `course.json`. You can also change the time and the free days there.
- **What the app checks:** code, SQL, projects and questions are checked by the app.
- **What the app cannot check:** practical tasks, such as Git, Docker, messages to clients and demos, are marked by the students themselves with a list of points. Please look at some of them each week. The most important ones are on the days 7, 14, 21, 26 and 27.
- **Private work:** the names, answers and code that students send are locked. Only people with a key of this course can read them in KGPractica, under Teach. A short summary of the progress stays public, and so does the name of the student's repository, which has the register number in it. To let another trainer read the work, use Teach → Share before the students begin.
- **Live final:** on day 27, each student shows the work to you for ten minutes. You play Farah from Fresh Kitchen. The task has example questions.
- **Answers:** the answers of the questions and the tests are in the files of the course, as in every KGPractica course. A student who searches there can find them. The live final shows who really understood the work.
- **Security tasks:** the students attack only their own program. Please say this clearly on day 19.

All clients in this course are invented.
