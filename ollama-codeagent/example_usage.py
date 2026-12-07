#!/usr/bin/env python3
"""
Example usage of the Ollama Code Agent
"""

from ollama_code_agent import OllamaCodeAgent


def example_basic_chat():
    """Basic chat example."""
    print("=== Basic Chat Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    response = agent.chat("What is the difference between a list and a tuple in Python?")
    print(response)


def example_code_analysis():
    """Code analysis example."""
    print("\n=== Code Analysis Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    code = """
def calculate_average(numbers):
    total = 0
    for num in numbers:
        total += num
    return total / len(numbers)
"""
    
    response = agent.analyze_code(code, language="python")
    print(response)


def example_code_generation():
    """Code generation example."""
    print("\n=== Code Generation Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    response = agent.generate_code(
        "Create a function that checks if a string is a palindrome",
        language="python"
    )
    print(response)


def example_debugging():
    """Debugging example."""
    print("\n=== Debugging Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    buggy_code = """
def factorial(n):
    if n == 0:
        return 1
    return n * factorial(n)
"""
    
    error_message = "RecursionError: maximum recursion depth exceeded"
    
    response = agent.debug_code(buggy_code, error_message, language="python")
    print(response)


def example_conversation_with_history():
    """Conversation with history example."""
    print("\n=== Conversation with History Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # First question
    response1 = agent.chat("What is a decorator in Python?")
    print(f"Q1: What is a decorator in Python?")
    print(f"A1: {response1}\n")
    
    # Follow-up question (uses context from previous response)
    response2 = agent.chat("Can you show me a simple example?")
    print(f"Q2: Can you show me a simple example?")
    print(f"A2: {response2}\n")
    
    # Clear history and ask again
    agent.clear_history()
    response3 = agent.chat("Can you show me a simple example?")
    print(f"Q3 (after clearing history): Can you show me a simple example?")
    print(f"A3: {response3}")


def example_model_switching():
    """Example of switching between models."""
    print("\n=== Model Switching Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # List available models
    models = agent.list_available_models()
    print("Available models:")
    for model in models:
        print(f"  - {model}")
    
    if len(models) > 1:
        # Switch to a different model
        agent.set_model(models[1] if models[1] != agent.model else models[0])
        print(f"\nSwitched to model: {agent.model}")


def example_custom_system_prompt():
    """Example with custom system prompt."""
    print("\n=== Custom System Prompt Example ===\n")
    
    agent = OllamaCodeAgent(model="glm-4.7-flash")
    
    # Set a custom system prompt
    agent.add_system_message(
        "You are a senior software engineer with 10+ years of experience. "
        "Focus on performance optimization and security best practices. "
        "Provide concise, production-ready code examples."
    )
    
    response = agent.chat("How should I handle user authentication in a web application?")
    print(response)


if __name__ == "__main__":
    # Run all examples
    example_basic_chat()
    example_code_analysis()
    example_code_generation()
    example_debugging()
    example_conversation_with_history()
    example_model_switching()
    example_custom_system_prompt()
    
    print("\n" + "=" * 50)
    print("All examples completed!")
    print("=" * 50)
