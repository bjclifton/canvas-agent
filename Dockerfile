# Start from the official Python 3.11 image (which is based on Linux)
FROM python:3.11-slim

# Set the working directory *inside* the container
# All future commands will run from /app
WORKDIR /app

# Copy *only* the requirements file in first
# Docker caches this, so it won't re-install packages
# unless this file changes. This saves a *ton* of time.
COPY requirements.txt .

# Install all the Python packages from your requirements file
RUN pip install -r requirements.txt

# Now, copy the rest of your project code into the container
COPY . .

# This keeps the container running so VS Code can attach to it.
# We'll override this later, but it's good for now.
CMD ["sleep", "infinity"]