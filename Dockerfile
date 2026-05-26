# Base image
FROM python:3.10

# Working directory
WORKDIR /app

# Copy files
COPY requirements.txt .

# Install dependencies
RUN pip install -r requirements.txt

# Copy remaining files
COPY . .

# Expose port
EXPOSE 5000

# Run application
CMD ["python", "app.py"]