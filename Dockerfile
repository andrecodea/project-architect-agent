# Use an official Python runtime as a parent image
FROM python:3.13-slim

# Set the working directory to /app
WORKDIR /app

# Copy configuration files
COPY pyproject.toml README.md ./

# Install dependencies based on pyproject.toml
# We use pip to install the package in editable mode or just dependencies
RUN pip install --no-cache-dir .

# Copy the current directory contents into the container at /app
COPY . .

# Run the agent
CMD ["python", "agent.py"]
