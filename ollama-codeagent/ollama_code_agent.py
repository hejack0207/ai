#!/usr/bin/env python3
"""
Ollama Code Agent - A code assistant using Ollama's local models
"""

import ollama
from typing import List, Dict, Optional, Callable, Any
import json
import sys
import os
import subprocess
import requests
from pathlib import Path





class OllamaCodeAgent:
    """A code agent that uses Ollama's local models to assist with coding tasks."""
    
    def __init__(self, model: str = "glm-4.7-flash", enable_tools: bool = True):
        """
        Initialize the Ollama Code Agent.
        
        Args:
            model: The Ollama model to use (default: glm-4.7-flash)
            enable_tools: Whether to enable tool calling features
        """
        self.model = model
        self.conversation_history: List[Dict[str, str]] = []
        self.enable_tools = enable_tools
        self.tools: List[Callable] = []
        self.available_functions: Dict[str, Callable] = {}
        self._setup_tools()
        
        self.system_prompt = """You are a helpful code assistant with access to various tools. You help users with:
- Writing and explaining code
- Debugging and fixing code issues
- Code reviews and refactoring suggestions
- Answering programming questions
- Providing best practices and patterns
- File operations (reading, writing, searching files)
- Web searches and fetching
- Running shell commands

When you need to use a tool, call it using the appropriate function. Always explain what you're doing before calling a tool.

Provide clear, concise, and accurate code examples and explanations."""
    
    def _setup_tools(self):
        """Initialize available tools."""
        if not self.enable_tools:
            return
        
        # Register tools as callable functions
        self._register_tool(self._tool_read_file)
        self._register_tool(self._tool_write_file)
        self._register_tool(self._tool_list_directory)
        self._register_tool(self._tool_search_files)
        self._register_tool(self._tool_run_command)
        self._register_tool(self._tool_web_search)
        self._register_tool(self._tool_fetch_url)
    
    def _register_tool(self, function: Callable):
        """Register a new tool from a function."""
        self.tools.append(function)
        self.available_functions[function.__name__] = function
    
    # Tool implementations
    def _tool_read_file(self, path: str) -> str:
        """Read the contents of a file at a given path.
        
        Args:
            path: Absolute path to the file to read
            
        Returns:
            The file contents as a string, or error message if failed
        """
        try:
            with open(path, 'r', encoding='utf-8') as f:
                return f.read()
        except Exception as e:
            return f"Error reading file: {str(e)}"
    
    def _tool_write_file(self, path: str, content: str) -> str:
        """Write content to a file at a given path.
        
        Args:
            path: Absolute path to the file to write
            content: Content to write to the file
            
        Returns:
            Success message or error message if failed
        """
        try:
            # Create parent directories if they don't exist
            os.makedirs(os.path.dirname(path), exist_ok=True)
            with open(path, 'w', encoding='utf-8') as f:
                f.write(content)
            return f"Successfully wrote to {path}"
        except Exception as e:
            return f"Error writing file: {str(e)}"
    
    def _tool_list_directory(self, path: str) -> str:
        """List files and directories in a given path.
        
        Args:
            path: Absolute path to the directory to list
            
        Returns:
            Newline-separated list of directory contents, or error message
        """
        try:
            items = os.listdir(path)
            items.sort()
            return "\n".join(items)
        except Exception as e:
            return f"Error listing directory: {str(e)}"
    
    def _tool_search_files(self, pattern: str, path: str = ".") -> str:
        """Search for text pattern in files within a directory.
        
        Args:
            pattern: Text pattern to search for (case-insensitive)
            path: Directory path to search in (default: current directory)
            
        Returns:
            Matching lines with file paths and line numbers, or no matches message
        """
        try:
            results = []
            for root, dirs, files in os.walk(path):
                # Skip hidden directories and common excludes
                dirs[:] = [d for d in dirs if not d.startswith('.') and d not in ['node_modules', '__pycache__', 'venv', '.git']]
                
                for file in files:
                    if file.endswith(('.py', '.js', '.ts', '.java', '.cpp', '.c', '.h', '.rb', '.go', '.rs', '.md', '.txt', '.json', '.yaml', '.yml')):
                        filepath = os.path.join(root, file)
                        try:
                            with open(filepath, 'r', encoding='utf-8', errors='ignore') as f:
                                for line_num, line in enumerate(f, 1):
                                    if pattern.lower() in line.lower():
                                        results.append(f"{filepath}:{line_num}: {line.strip()}")
                        except:
                            continue
            
            if not results:
                return f"No matches found for '{pattern}'"
            return "\n".join(results[:50])  # Limit to 50 results
        except Exception as e:
            return f"Error searching files: {str(e)}"
    
    def _tool_run_command(self, command: str, timeout: int = 30) -> str:
        """Execute a shell command and return the output.
        
        Args:
            command: Shell command to execute
            timeout: Maximum time to wait for command completion in seconds
            
        Returns:
            Command output including stdout, stderr, and return code
        """
        try:
            result = subprocess.run(
                command,
                shell=True,
                capture_output=True,
                text=True,
                timeout=timeout
            )
            output = result.stdout
            if result.stderr:
                output += "\n" + result.stderr
            output += f"\n(return code: {result.returncode})"
            return output
        except subprocess.TimeoutExpired:
            return f"Command timed out after {timeout} seconds"
        except Exception as e:
            return f"Error running command: {str(e)}"
    
    def _tool_web_search(self, query: str, num_results: int = 5) -> str:
        """Search the web for information using DuckDuckGo.
        
        Args:
            query: Search query string
            num_results: Number of search results to return
            
        Returns:
            Formatted search results with titles, URLs, and snippets
        """
        try:
            from duckduckgo_search import DDGS
            results = []
            with DDGS() as ddgs:
                for result in ddgs.text(query, max_results=num_results):
                    results.append(f"{result['title']}\n{result['href']}\n{result.get('body', '')}\n")
            return "\n".join(results) if results else "No results found"
        except ImportError:
            return "Web search requires 'duckduckgo-search' package. Install with: pip install duckduckgo-search"
        except Exception as e:
            return f"Error performing web search: {str(e)}"
    
    def _tool_fetch_url(self, url: str) -> str:
        """Fetch content from a URL.
        
        Args:
            url: URL to fetch content from
            
        Returns:
            URL content (limited to 10000 characters), or error message
        """
        try:
            response = requests.get(url, timeout=10)
            response.raise_for_status()
            return response.text[:10000]  # Limit to 10000 characters
        except Exception as e:
            return f"Error fetching URL: {str(e)}"
    
    def set_model(self, model: str):
        """Change the model being used."""
        self.model = model
    
    def add_system_message(self, message: str):
        """Add or update the system prompt."""
        self.system_prompt = message
    
    def chat(self, user_message: str, include_history: bool = True, auto_tool_call: bool = False) -> str:
        """
        Send a message to the model and get a response.
        
        Args:
            user_message: The message from the user
            include_history: Whether to include conversation history
            auto_tool_call: Whether to automatically execute tool calls using agent loop
            
        Returns:
            The model's response
        """
        messages = [{"role": "system", "content": self.system_prompt}]
        
        if include_history:
            messages.extend(self.conversation_history)
        
        messages.append({"role": "user", "content": user_message})
        
        try:
            if self.enable_tools and auto_tool_call:
                # Use agent loop for automatic tool calling
                return self._chat_with_agent_loop(messages)
            else:
                # Simple chat without tools
                response = ollama.chat(model=self.model, messages=messages)
                assistant_message = response['message']['content']
                
                # Update conversation history
                self.conversation_history.append({"role": "user", "content": user_message})
                self.conversation_history.append({"role": "assistant", "content": assistant_message})
                
                return assistant_message
        except Exception as e:
            return f"Error communicating with Ollama: {str(e)}"
    
    def _chat_with_agent_loop(self, messages: List[Dict]) -> str:
        """
        Chat with automatic tool calling using agent loop pattern.
        
        Args:
            messages: Initial messages including system prompt and user message
            
        Returns:
            The final response after all tool calls are completed
        """
        while True:
            # Call the model with tools
            response = ollama.chat(
                model=self.model,
                messages=messages,
                tools=self.tools,
                think=True
            )
            
            # Add assistant response to messages
            messages.append(response.message)
            
            # Check if there are tool calls
            if response.message.tool_calls:
                # Execute each tool call
                for tool_call in response.message.tool_calls:
                    tool_name = tool_call.function.name
                    arguments = tool_call.function.arguments
                    
                    # Find and execute the tool
                    if tool_name in self.available_functions:
                        try:
                            result = self.available_functions[tool_name](**arguments)
                            # Add tool result to messages
                            messages.append({
                                "role": "tool",
                                "tool_name": tool_name,
                                "content": str(result)
                            })
                        except Exception as e:
                            messages.append({
                                "role": "tool",
                                "tool_name": tool_name,
                                "content": f"Error executing tool: {str(e)}"
                            })
                    else:
                        messages.append({
                            "role": "tool",
                            "tool_name": tool_name,
                            "content": f"Unknown tool: {tool_name}"
                        })
            else:
                # No more tool calls, we're done
                break
        
        # Update conversation history with all messages except system prompt
        self.conversation_history.extend(messages[1:])
        
        # Return the final assistant message content
        return response.message.content
    
    def chat_with_tools(self, user_message: str, include_history: bool = True) -> str:
        """
        Chat with automatic tool calling enabled.
        
        Args:
            user_message: The message from the user
            include_history: Whether to include conversation history
            
        Returns:
            The model's response with tool execution results
        """
        return self.chat(user_message, include_history=include_history, auto_tool_call=True)
    
    def list_tools(self) -> List[str]:
        """List available tools."""
        if not self.enable_tools:
            return ["Tools are disabled"]
        return [f"{func.__name__}: {func.__doc__.split(chr(10))[0] if func.__doc__ else 'No description'}" 
                for func in self.tools]
    
    def clear_history(self):
        """Clear the conversation history."""
        self.conversation_history = []
    
    def analyze_code(self, code: str, language: str = "python") -> str:
        """
        Analyze a piece of code and provide insights.
        
        Args:
            code: The code to analyze
            language: The programming language
            
        Returns:
            Analysis and suggestions
        """
        prompt = f"""Analyze the following {language} code. Provide:
1. A brief explanation of what the code does
2. Any potential issues or bugs
3. Suggestions for improvement
4. Best practices that could be applied

Code:
```{language}
{code}
```"""
        return self.chat(prompt, include_history=False)
    
    def generate_code(self, description: str, language: str = "python") -> str:
        """
        Generate code based on a description.
        
        Args:
            description: Description of what the code should do
            language: The programming language
            
        Returns:
            Generated code with explanation
        """
        prompt = f"""Write {language} code for the following task. Include comments and error handling where appropriate.

Task: {description}

Provide the code and a brief explanation."""
        return self.chat(prompt, include_history=False)
    
    def debug_code(self, code: str, error_message: str = "", language: str = "python") -> str:
        """
        Help debug code with an optional error message.
        
        Args:
            code: The code that has issues
            error_message: The error message (if any)
            language: The programming language
            
        Returns:
            Debugging suggestions and fixes
        """
        prompt = f"""Help debug the following {language} code.
{'Error message: ' + error_message if error_message else 'No error message provided.'}

Code:
```{language}
{code}
```

Identify the issue and provide a fix with explanation."""
        return self.chat(prompt, include_history=False)
    
    def list_available_models(self) -> List[str]:
        """
        List available Ollama models.
        
        Returns:
            List of model names
        """
        try:
            models = ollama.list()
            return [model['name'] for model in models['models']]
        except Exception as e:
            print(f"Error listing models: {str(e)}")
            return []


def interactive_mode(agent: OllamaCodeAgent):
    """Run the agent in interactive mode."""
    print("=== Ollama Code Agent - Interactive Mode ===")
    print(f"Using model: {agent.model}")
    print("Type 'quit', 'exit', or press Ctrl+C to exit")
    print("Type 'clear' to clear conversation history")
    print("Type 'models' to list available models")
    print("Type 'model <name>' to switch models")
    print("Type 'tools' to list available tools")
    print("Type 'auto' to toggle automatic tool calling")
    print("-" * 50)
    
    auto_tool_call = True
    
    while True:
        try:
            user_input = input("\nYou: ").strip()
            
            if not user_input:
                continue
            
            if user_input.lower() in ['quit', 'exit']:
                print("Goodbye!")
                break
            
            if user_input.lower() == 'clear':
                agent.clear_history()
                print("Conversation history cleared.")
                continue
            
            if user_input.lower() == 'models':
                models = agent.list_available_models()
                print("\nAvailable models:")
                for model in models:
                    print(f"  - {model}")
                continue
            
            if user_input.lower() == 'tools':
                tools = agent.list_tools()
                print("\nAvailable tools:")
                for tool in tools:
                    print(f"  - {tool}")
                continue
            
            if user_input.lower() == 'auto':
                auto_tool_call = not auto_tool_call
                print(f"Automatic tool calling: {'enabled' if auto_tool_call else 'disabled'}")
                continue
            
            if user_input.lower().startswith('model '):
                new_model = user_input[6:].strip()
                if new_model:
                    agent.set_model(new_model)
                    print(f"Switched to model: {new_model}")
                continue
            
            if auto_tool_call:
                response = agent.chat_with_tools(user_input)
            else:
                response = agent.chat(user_input)
            print(f"\nAgent: {response}")
            
        except KeyboardInterrupt:
            print("\nGoodbye!")
            break
        except EOFError:
            print("\nGoodbye!")
            break


def main():
    """Main entry point."""
    import argparse
    
    parser = argparse.ArgumentParser(description="Ollama Code Agent")
    parser.add_argument("--model", "-m", default="glm-4.7-flash", help="Ollama model to use")
    parser.add_argument("--interactive", "-i", action="store_true", 
                        help="Run in interactive mode")
    parser.add_argument("--message", "-msg", help="Single message to send")
    parser.add_argument("--code", "-c", help="Code to analyze")
    parser.add_argument("--generate", "-g", help="Description for code generation")
    parser.add_argument("--debug", "-d", help="Code to debug")
    parser.add_argument("--error", "-e", help="Error message for debugging")
    parser.add_argument("--language", "-l", default="python", 
                        help="Programming language (for code tasks)")
    parser.add_argument("--no-tools", action="store_true", 
                        help="Disable tool calling features")
    parser.add_argument("--auto-tools", action="store_true", 
                        help="Enable automatic tool calling for messages")
    parser.add_argument("--read", "-r", help="Read a file and display its contents")
    parser.add_argument("--write", "-w", nargs=2, metavar=('PATH', 'CONTENT'),
                        help="Write content to a file")
    parser.add_argument("--list-dir", "-ld", help="List contents of a directory")
    parser.add_argument("--search", "-s", nargs='+', 
                        help="Search for text in files: --search pattern [directory]")
    parser.add_argument("--run", help="Run a shell command")
    parser.add_argument("--web", help="Search the web")
    parser.add_argument("--fetch", help="Fetch content from a URL")
    parser.add_argument("--list-tools", action="store_true", 
                        help="List available tools")
    
    args = parser.parse_args()
    
    agent = OllamaCodeAgent(model=args.model, enable_tools=not args.no_tools)
    
    if args.interactive:
        interactive_mode(agent)
    elif args.list_tools:
        tools = agent.list_tools()
        print("Available tools:")
        for tool in tools:
            print(f"  - {tool}")
    elif args.read:
        result = agent._tool_read_file(args.read)
        print(result)
    elif args.write:
        path, content = args.write
        result = agent._tool_write_file(path, content)
        print(result)
    elif args.list_dir:
        result = agent._tool_list_directory(args.list_dir)
        print(result)
    elif args.search:
        pattern = args.search[0]
        path = args.search[1] if len(args.search) > 1 else "."
        result = agent._tool_search_files(pattern, path)
        print(result)
    elif args.run:
        result = agent._tool_run_command(args.run)
        print(result)
    elif args.web:
        result = agent._tool_web_search(args.web)
        print(result)
    elif args.fetch:
        result = agent._tool_fetch_url(args.fetch)
        print(result)
    elif args.message:
        if args.auto_tools:
            response = agent.chat_with_tools(args.message, include_history=False)
        else:
            response = agent.chat(args.message, include_history=False)
        print(response)
    elif args.code:
        response = agent.analyze_code(args.code, args.language)
        print(response)
    elif args.generate:
        response = agent.generate_code(args.generate, args.language)
        print(response)
    elif args.debug:
        response = agent.debug_code(args.debug, args.error or "", args.language)
        print(response)
    else:
        parser.print_help()


if __name__ == "__main__":
    main()
