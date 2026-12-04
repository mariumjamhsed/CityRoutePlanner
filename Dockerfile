# Builds the C++ engine and runs the Python bridge (used by Render).
FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends g++ && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY . /tmp/src
# Arrange the flat repo into the layout server.py expects.
RUN mkdir -p backend web data bridge \
 && cp /tmp/src/*.h /tmp/src/main.cpp backend/ \
 && cp /tmp/src/index.html /tmp/src/style.css /tmp/src/app.js web/ \
 && cp /tmp/src/map.txt data/ \
 && cp /tmp/src/server.py bridge/ \
 && rm -rf /tmp/src \
 && g++ -std=c++17 -O2 -o backend/planner backend/main.cpp
ENV HOST=0.0.0.0 PYTHONUNBUFFERED=1
EXPOSE 8000
CMD ["python", "bridge/server.py"]
