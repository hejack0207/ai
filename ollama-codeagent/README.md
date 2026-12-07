# Ollama Code Agent

A Python-based code assistant that uses Ollama's local models to help with coding tasks including code analysis, generation, debugging, and general programming questions. Now includes comprehensive tool calling capabilities for file operations, web searches, and shell command execution.

## Prerequisites

1. **Ollama** must be installed and running on your system
   - Install from: https://ollama.ai
   - Start the Ollama server: `ollama serve`

2. **Python 3.7+** must be installed

3. **At least one Ollama model** must be downloaded
   - Example: `ollama pull glm-4.7-flash`

## Installation

1. Clone or download this repository

2. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

3. Make the script executable (optional):
   ```bash
   chmod +x ollama_code_agent.py
   ```

## Usage

### Interactive Mode

Run the agent in interactive mode for a chat-like experience:

```bash
python ollama_code_agent.py --interactive
```

Or with a specific model:

```bash
python ollama_code_agent.py -i -m glm-4.7-flash
```

**Interactive commands:**
- `quit` or `exit` - Exit the agent
- `clear` - Clear conversation history
- `models` - List available Ollama models
- `model <name>` - Switch to a different model
- `tools` - List available tools
- `auto` - Toggle automatic tool calling

### Command-Line Options

```bash
python ollama_code_agent.py [OPTIONS]
```

**Basic Options:**
- `-m, --model MODEL` - Ollama model to use (default: glm-4.7-flash)
- `-i, --interactive` - Run in interactive mode
- `--message MSG` - Send a single message
- `--auto-tools` - Enable automatic tool calling for messages
- `--no-tools` - Disable tool calling features

**Code Operations:**
- `-c, --code CODE` - Analyze code
- `-g, --generate DESCRIPTION` - Generate code from description
- `-d, --debug CODE` - Debug code
- `-e, --error ERROR` - Error message for debugging
- `-l, --language LANGUAGE` - Programming language (default: python)

**Tool Operations:**
- `--list-tools` - List available tools
- `-r, --read PATH` - Read a file
- `-w, --write PATH CONTENT` - Write content to a file
- `-ld, --list-dir PATH` - List directory contents
- `-s, --search PATTERN [DIRECTORY]` - Search for text in files
- `--run COMMAND` - Execute a shell command
- `--web QUERY` - Search the web
- `--fetch URL` - Fetch content from a URL

### Examples

**Single message:**
```bash
python ollama_code_agent.py --message "Explain list comprehension in Python"
```

**Single message with automatic tool calling:**
```bash
python ollama_code_agent.py --auto-tools --message "Read the README.md file and summarize it"
```

**Read a file:**
```bash
python ollama_code_agent.py --read /path/to/file.txt
```

**Write a file:**
```bash
python ollama_code_agent.py --write /path/to/file.txt "Hello, World!"
```

**List directory:**
```bash
python ollama_code_agent.py --list-dir /path/to/directory
```

**Search files:**
```bash
python ollama_code_agent.py --search "import" .
```

**Run shell command:**
```bash
python ollama_code_agent.py --run "ls -la"
```

**Web search:**
```bash
python ollama_code_agent.py --web "Python async programming tutorial"
```

**Fetch URL:**
```bash
python ollama_code_agent.py --fetch https://example.com
```

**Analyze code:**
```bash
python ollama_code_agent.py -c "def add(a, b): return a + b"
```

**Generate code:**
```bash
python ollama_code_agent.py -g "Create a function to reverse a string"
```

**Debug code:**
```bash
python ollama_code_agent.py -d "your buggy code here" -e "error message here"
```

## Tool Calling Features

The code agent now includes comprehensive tool calling capabilities that allow it to interact with your system:

### Available Tools

1. **read_file** - Read the contents of a file at a given path
2. **write_file** - Write content to a file at a given path
3. **list_directory** - List files and directories in a given path
4. **search_files** - Search for text in files within a directory
5. **run_command** - Execute a shell command and return the output
6. **web_search** - Search the web for information (uses DuckDuckGo)
7. **fetch_url** - Fetch content from a URL

### Using Tools in Chat

When tool calling is enabled, the agent can automatically use tools to help with your requests. For example:

```python
agent = OllamaCodeAgent(model="glm-4.7-flash")

# Enable automatic tool calling
response = agent.chat_with_tools("Read the requirements.txt file and tell me what dependencies are needed")
```

The agent will automatically call the appropriate tools and use the results to answer your question.

### Direct Tool Access

You can also call tools directly:

```python
agent = OllamaCodeAgent(model="glm-4.7-flash")

# Read a file
content = agent._tool_read_file("/path/to/file.txt")

# Write a file
agent._tool_write_file("/path/to/output.txt", "Content to write")

# Run a command
output = agent._tool_run_command("ls -la")

# Search files
results = agent._tool_search_files("import", ".")
```

## Using as a Python Library

```python
from ollama_code_agent import OllamaCodeAgent

# Initialize the agent with tools enabled
agent = OllamaCodeAgent(model="glm-4.7-flash")

# Chat with the agent
response = agent.chat("What is Python?")
print(response)

# Chat with automatic tool calling
response = agent.chat_with_tools("Read the README.md and summarize it")
print(response)

# Analyze code
code = """
def greet(name):
    print(f"Hello, {name}!")
"""
analysis = agent.analyze_code(code, language="python")
print(analysis)

# Generate code
generated = agent.generate_code("Create a function to sort a list")
print(generated)

# Debug code
debug_result = agent.debug_code("buggy code here", "error message")
print(debug_result)

# List available tools
tools = agent.list_tools()
for tool in tools:
    print(tool)

# Use tools directly
file_content = agent._tool_read_file("requirements.txt")
print(file_content)
```

## Available Features

- **Chat Mode**: Conversational AI with context awareness
- **Tool Calling**: Automatic and direct access to file operations, web search, and shell commands
- **Code Analysis**: Get insights, suggestions, and best practices for your code
- **Code Generation**: Generate code from natural language descriptions
- **Debugging Help**: Get assistance with fixing bugs and errors
- **Conversation History**: Maintains context across multiple messages
- **Model Switching**: Easily switch between different Ollama models
- **Custom System Prompts**: Customize the agent's behavior

## Running Examples

The repository includes example usage scripts:

**Basic examples:**
```bash
python example_usage.py
```

**Tool calling examples:**
```bash
python example_tools_usage.py
```

This will run through various examples demonstrating the agent's capabilities including tool calling.

## Troubleshooting

**Ollama connection error:**
- Ensure Ollama is running: `ollama serve`
- Check that Ollama is accessible at the default port (11434)

**Model not found:**
- Pull the model: `ollama pull <model-name>`
- List available models: `ollama list`

**Example: Pull the glm-4.7-flash model:**
```bash
ollama pull glm-4.7-flash
```

**Web search not working:**
- Ensure `duckduckgo-search` is installed: `pip install duckduckgo-search`
- Check your internet connection

**Python not found:**
- Ensure Python 3.7+ is installed: `python3 --version`

## License

This project is open source and available for educational and commercial use.