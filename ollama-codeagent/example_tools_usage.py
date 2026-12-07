#!/usr/bin/env python3
"""
Example usage of the Ollama Code Agent with tool calling features
"""

from ollama_code_agent import OllamaCodeAgent


def example_list_tools():
    """List all available tools."""
    print("=== Available Tools ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    tools = agent.list_tools()
    for tool in tools:
        print(f"  {tool}")


def example_file_operations():
    """Demonstrate file operation tools."""
    print("\n=== File Operations Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Write a file
    test_file = "/tmp/test_agent_file.txt"
    content = "Hello from Ollama Code Agent!\nThis is a test file."
    result = agent._tool_write_file(test_file, content)
    print(f"Write result: {result}")
    
    # Read the file back
    result = agent._tool_read_file(test_file)
    print(f"\nFile contents:\n{result}")
    
    # List directory
    result = agent._tool_list_directory("/tmp")
    print(f"\nDirectory listing:\n{result}")


def example_search_files():
    """Demonstrate file search functionality."""
    print("\n=== File Search Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Search for "import" in current directory
    result = agent._tool_search_files("import", ".")
    print(f"Search results for 'import':\n{result}")


def example_shell_commands():
    """Demonstrate shell command execution."""
    print("\n=== Shell Commands Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Run a simple command
    result = agent._tool_run_command("echo 'Hello from shell!'")
    print(f"Command result:\n{result}")
    
    # Run a Python command
    result = agent._tool_run_command("python3 --version")
    print(f"\nPython version:\n{result}")


def example_web_search():
    """Demonstrate web search functionality."""
    print("\n=== Web Search Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Search for something
    result = agent._tool_web_search("Python list comprehension tutorial", num_results=3)
    print(f"Search results:\n{result}")


def example_chat_with_tools():
    """Demonstrate chat with automatic tool calling."""
    print("\n=== Chat with Tools Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Ask the agent to use tools
    question = "Read the ollama_code_agent.py file and tell me what tools are available"
    print(f"Question: {question}")
    response = agent.chat_with_tools(question, include_history=False)
    print(f"\nResponse:\n{response}")


def example_direct_tool_call():
    """Demonstrate calling tools directly."""
    print("\n=== Direct Tool Call Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Call a tool directly using the available_functions dict
    tool_name = "_tool_list_directory"
    arguments = {"path": "/home/he/ai/ollama-codeagent"}
    result = agent.available_functions[tool_name](**arguments)
    print(f"Tool {tool_name} result:\n{result}")


def example_complex_task():
    """Demonstrate a complex task using multiple tools."""
    print("\n=== Complex Task Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    task = """
    I need you to:
    1. List the files in the current directory
    2. Read the requirements.txt file
    3. Tell me what dependencies are listed
    """
    
    print(f"Task: {task}")
    response = agent.chat_with_tools(task, include_history=False)
    print(f"\nResponse:\n{response}")


def example_code_with_tools():
    """Demonstrate code analysis using tools."""
    print("\n=== Code Analysis with Tools Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    task = """
    Analyze the code in example_usage.py. Read the file first, then provide:
    1. What the code does
    2. What functions are defined
    3. Any improvements you'd suggest
    """
    
    print(f"Task: {task}")
    response = agent.chat_with_tools(task, include_history=False)
    print(f"\nResponse:\n{response}")


if __name__ == "__main__":
    print("=" * 60)
    print("Ollama Code Agent - Tool Calling Examples")
    print("=" * 60)
    
    # Run all examples
    example_list_tools()
    example_file_operations()
    example_search_files()
    example_shell_commands()
    example_web_search()
    example_direct_tool_call()
    example_chat_with_tools()
    example_complex_task()
    example_code_with_tools()
    
    print("\n" + "=" * 60)
    print("All tool examples completed!")
    print("=" * 60)