# Use the official minimal bash image (Alpine-based)
FROM bash:latest

# Install vim for manual edits inside the container (as you requested)
# RUN apk add --no-cache vim

WORKDIR /app

# Copy your script and data
COPY sum.sh .
COPY data.txt .

# Ensure the script has execution permissions
RUN chmod +x sum.sh

# Run script with bash explicitly
CMD ["bash", "sum.sh", "data.txt"]