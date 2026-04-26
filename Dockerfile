# Step 1: Start from official Python base image
FROM python:3.11-slim

# Step 2: Set working directory inside container
WORKDIR /app

# Step 3: Copy requirements first (layer caching optimization)
COPY requirements.txt .

# Step 4: Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Copy application code
COPY app.py .

# Step 6: Expose the port the app runs on
EXPOSE 5000

# Step 7: Command to run when container starts
CMD ["python", "app.py"]
