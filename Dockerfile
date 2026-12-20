# ميزان — Dockerfile للنشر (Render / Railway / Cloud Run ...)
FROM node:22-slim

WORKDIR /app

# تثبيت الاعتماديات (نحتاج tsx وvite وقت التشغيل/البناء)
COPY package.json ./
RUN npm install --legacy-peer-deps --no-audit --no-fund

# نسخ الشيفرة وبناء الواجهة (ينتج مجلد dist)
COPY . .
RUN npm run build

ENV NODE_ENV=production
ENV PORT=8080
EXPOSE 8080

# الخادم يقرأ PORT من البيئة، ويقدّم dist ونقاط /api/*
CMD ["npx", "tsx", "server.ts"]
