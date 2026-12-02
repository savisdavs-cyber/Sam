FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY fen-hls-lab/server.cjs fen-hls-lab/generate.sh ./
RUN sh generate.sh
ENV PORT=8080
EXPOSE 8080
CMD ["node","server.cjs"]
