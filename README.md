# AI Agent Fundamentals Workshop

## Objective
By the end, you can build an AI agent in plain Python, with no framework. It remembers the talk, calls your tools in a loop, fixes its own mistakes, and stops to ask you before a risky step.

## Who it is for
- Developers who have called a model API once or twice.
- People who want to see what an agent framework does inside, before they pick one.
- Not for you if you have never written Python. Not for you if you want a ready agent product to install.

## Before you start
- Python 3.11. The setup step picks it for you.
- [uv](https://docs.astral.sh/uv/getting-started/installation/), the Python package tool.
- An Anthropic API key from the [Claude Console](https://console.anthropic.com/). The notebooks use a low-cost model by default.
- Docker, only if you want to run it in a container.

## Run it
1. Get the code.

```bash
git clone https://github.com/learnwithparam/ai-agent-fundamentals-workshop.git
cd ai-agent-fundamentals-workshop
```

Expect: a folder with nine notebooks, from `01-agent-fundamentals.ipynb` to `09-practical-agent.ipynb`.

2. Set up. This makes your `.env` file and installs the packages.

```bash
make setup
```

Expect: `Made .env. Paste your ANTHROPIC_API_KEY into it.`, then uv lists the packages it installed.

3. Open `.env` and paste your key after `ANTHROPIC_API_KEY=`.

Expect: one line that reads `ANTHROPIC_API_KEY=` and then your key, with no spaces.

4. Check the notebooks. This needs no key and calls no model.

```bash
make check
```

Expect: `check: 0 problems`.

5. Start JupyterLab.

```bash
make run
```

Expect: a link that starts with `http://localhost:8888`. Open it, then open `01-agent-fundamentals.ipynb` and run the cells from the top.

If a cell says `No key found`, your `.env` file has no key yet. Go back to step 3.

To use Docker instead, run `make setup`, then `make build` and `make up`.

Expect: JupyterLab at `http://localhost:8888`. Stop it with `make down`.

## The picture
![The agent loop with an approval pause](docs/images/agent-loop.svg)

You ask. The model picks the next step. If it wants a safe tool, your code runs it and sends back the result. Then the model picks again.

If it wants a risky tool, your code saves the run to a file and pauses. A person says yes or no, and the run picks up from the file. When the model needs no more tools, it answers.

```mermaid
flowchart LR
  You[You ask] --> Model[Model picks the next step]
  Model -- tool call --> Safe[Your code runs a safe tool]
  Safe -- result --> Model
  Model -- risky call --> Pause[Save to a file and pause]
  Pause --> Person[Person says yes or no]
  Person -- resume --> Model
  Model -- no tools --> Answer[Answer in plain text]
```

A real run from notebook 08. The agent pauses before it unlocks the door.

![A real run from notebook 08. The agent pauses before it unlocks the door](docs/images/approval-run.png)

## Lessons
Work through the notebooks in order. Each one builds on the last.

| Notebook | Title | What you build |
| --- | --- | --- |
| `01-agent-fundamentals.ipynb` | Agent Fundamentals: Your First Agent, No Framework | An agent that remembers your name |
| `02-react-pattern.ipynb` | The ReAct Pattern: Think, Then Act | A think, act and observe loop that reads plain text |
| `03-tool-integration.ipynb` | Tool Integration: Native Function Calling | A smart home helper with tool schemas |
| `04-agent-loop.ipynb` | The Agent Loop: Let the Model Drive | A reusable agent class with a step limit |
| `05-memory-basics.ipynb` | Memory Basics: Long Talks Without Running Out of Room | Window memory, summary memory and prompt caching |
| `06-ai-workflows.ipynb` | AI Workflows: Steps You Plan Ahead | A router with a checked schema, and a chain |
| `07-error-handling.ipynb` | Error Handling: Agents That Fix Their Own Mistakes | A command parser that fixes its own errors |
| `08-human-in-the-loop.ipynb` | Human in the Loop: Pause, Save, Resume | An approval step that saves to a file and resumes |
| `09-practical-agent.ipynb` | Capstone: A Personal Office Manager | An office agent that asks before it sends email |

Every model call goes through `llm.py`. It picks the model, reads your key, and adds up the cost in `llm.METER`. It also stops a run once it has spent the cap set in `SPEND_CAP_USD`, one US dollar if you set nothing.

## Switch provider
The notebooks never name a model. `llm.py` uses `anthropic/claude-haiku-5-5` unless you set another one in `.env`.

To use another provider, add two lines to `.env`: the model and that provider's key. For example:

```bash
LITELLM_MODEL=openrouter/nvidia/nemotron-3.5-lightning
OPENROUTER_API_KEY=your key here
```

The model id has the form `provider/model`. [LiteLLM](https://docs.litellm.ai/docs/providers) lists the providers. `env.example` shows lines for Gemini, Fireworks and OpenAI too. Prompt caching in notebook 05 and tool calls in notebooks 03 to 09 need a model that supports them.

## Where to go next
- Take the free course that goes with this workshop: [AI Agents Fundamentals](https://www.learnwithparam.com/classic/ai-agents-fundamentals).
- Try the notebooks again with a framework. Now you know what it does for you.
- Run `make verify` to run every notebook on a real model. It needs a key and spends real money, up to one US dollar.

This workshop is under the MIT license. See [LICENSE](LICENSE).
