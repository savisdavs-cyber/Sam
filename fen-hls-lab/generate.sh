#!/bin/sh
set -eu
cd "$(dirname "$0")"
for movie in a b; do
  mkdir -p "media/$movie/360" "media/$movie/720"
  hue=0
  if [ "$movie" = b ]; then hue=100; fi
  ffmpeg -hide_banner -loglevel error -y -f lavfi -i "testsrc2=size=1280x720:rate=15" -f lavfi -i "sine=frequency=440:sample_rate=48000" -t 120 -vf "hue=h=$hue" -c:v libx264 -threads 2 -preset ultrafast -crf 24 -pix_fmt yuv420p -c:a aac -b:a 64k -movflags +faststart "media/$movie/original.mp4"
  for height in 360 720; do
    bitrate=450k
    if [ "$height" = 720 ]; then bitrate=1200k; fi
    ffmpeg -hide_banner -loglevel error -y -i "media/$movie/original.mp4" -vf "scale=-2:$height" -c:v libx264 -threads 2 -preset ultrafast -b:v "$bitrate" -maxrate "$bitrate" -bufsize 2400k -g 60 -keyint_min 60 -sc_threshold 0 -c:a aac -b:a 64k -hls_time 4 -hls_playlist_type vod -hls_segment_filename "media/$movie/$height/seg%04d.ts" "media/$movie/$height/index.m3u8"
  done
  printf '#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-STREAM-INF:BANDWIDTH=650000,RESOLUTION=640x360\n360/index.m3u8\n#EXT-X-STREAM-INF:BANDWIDTH=1500000,RESOLUTION=1280x720\n720/index.m3u8\n' > "media/$movie/master.m3u8"
done
