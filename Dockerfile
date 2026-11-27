
FROM denoland/deno:2.9.7

WORKDIR /app

COPY . .

RUN deno cache main.js

EXPOSE 8000

CMD ["deno", "run", "--allow-env=PORT", "--allow-ffi", "--allow-net", "--allow-read=.", "--allow-write=.", "main.js"]
