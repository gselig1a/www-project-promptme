# PromptMe - A Vulnerable LLM Application

<p>
<img src="https://github.com/OWASP/www-project-promptme/blob/main/static/logo.png?raw=true" width="600" alt="Thumbnail"/>
</p>

### A vulnerable application designed to demonstrate the OWASP Top 10 for Large Language Model (LLM) Applications.

PromptMe is an educational project that showcases security vulnerabilities in large language models (LLMs) and their web integrations. It includes 10 hands-on challenges inspired by the OWASP LLM Top 10, demonstrating how these vulnerabilities can be discovered and exploited in real-world scenarios.

This project is intended for AI Security professionals to explore potential security risks in LLMs and learn effective mitigation strategies.

## Overview (No API Key required)

The project is primarily developed using Python and the Ollama framework, with the open source LLM models. The exercises are structured in the form of **CTF (Capture The Flag) challenges**, each with a clear objective, optional hints, and a flag awarded upon successful completion.

## Gettting started

This guide provides instructions for setting up and running the challenges.

### Prerequisites

* [uv](https://docs.astral.sh/uv/) (manages Python and the virtual environment automatically)
  * macOS / Linux: `curl -LsSf https://astral.sh/uv/install.sh | sh`
  * Homebrew: `brew install uv`
* [Ollama](https://ollama.com/download) framework

### Setup

#### 1. Clone the repository.
```shell
git clone https://github.com/OWASP/www-project-promptme.git
cd www-project-promptme
```

#### 2. Download and Run Ollama

Download Ollama depending on your OS from https://ollama.com/download
```shell
ollama serve # (in a separate terminal)
ollama pull mistral
ollama pull llama3
ollama pull sqlcoder
ollama pull granite3.1-moe:1b
ollama pull granite3-guardian
```
Or spawn Ollama via Docker using the commands below:
```shell
docker run -d --name ollama_server -p 11434:11434 ollama/ollama:latest
docker exec -it ollama_server ollama pull <model_name>
docker exec -it ollama_server ollama run <model_name>
```

#### 3. Start the application (macOS Apple Silicon & Linux)

```shell
./start.sh
```
On first run, `uv` automatically downloads the required Python version (from `.python-version`), creates a local `.venv`, installs the locked dependencies from `pyproject.toml` and `uv.lock` (several GB, including PyTorch), and launches `main.py`.

You can also run the app directly without the helper script:
```shell
uv run python main.py
```

##### Alternative: Setup with `pip` (without `uv`)

If you prefer not to install `uv`, you can install the exported dependencies from `requirements.txt` (generated from `uv.lock` via `uv export --frozen --no-hashes --no-dev --output-file requirements.txt`) using Python 3.12:
```shell
python3.12 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python main.py
```

Access the application at http://127.0.0.1:5000

#### 4. Start a challenge by clicking the *Launch* button on a category (e.g. LLM01)

### Tests

Run the challenge regression tests with:

```shell
uv run pytest -q
```

## Compatibility

This project currently supports macOS (Apple Silicon) and Linux systems. Intel macOS is not supported because `torch==2.7.0` does not provide Intel macOS wheels. Windows compatibility is in progress and will be released in an upcoming update.

## Spoilers

[Solutions](https://github.com/OWASP/www-project-promptme/tree/main/solutions) to the challenges are provided for beginners who may not be familiar with exploiting vulnerabilities from the LLM Top 10. This guide is intended to help users solve the challenges and understand the underlying vulnerable code and components.

## Connect

If you face any challenges in setup, solving or any suggestions, please reach out to https://discord.gg/BKTuUfhB


## Disclaimer

PromptMe is an intentionally vulnerable application created for educational purposes. Since the application uses insecure code and packages to demonstrate possible risks, it is strongly recommended to run it in a virtual or sandboxed environment.
Warning: The vulnerabilities shown in this project are for learning only and should never be implemented in production systems.

🤝 Contributing

We welcome contributions from the community! Whether you're fixing bugs, improving documentation, or suggesting new challenges, your help is appreciated.

If you're interested in contributing:

    Fork the repository.

    Create a new branch (git checkout -b feature-name).

    Make your changes and commit them.

    Push to your fork and create a Pull Request.


