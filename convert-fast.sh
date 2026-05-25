#!/bin/bash

for f in *.{mkv,mp4,mov,avi,webm}; do
  [ -e "$f" ] || continue
  out="${f%.*}_fast.mov"

  if [ -f "$out" ]; then
    echo "Pulando $f (já convertido)"
    continue
  fi

  ffmpeg -threads 0 -i "$f" \
  -map 0:v:0 -map 0:a? \
  -vsync cfr -fps_mode cfr \
  -c:v dnxhd -profile:v dnxhr_sq \
  -pix_fmt yuv422p \
  -c:a pcm_s16le \
  -movflags +faststart \
  "$out"
done
