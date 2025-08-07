
# استخدم صورة Python الرسمية
FROM python:3.11-slim

# إعداد مجلد العمل
WORKDIR /app

# نسخ الملفات المطلوبة
COPY . /app/

# تثبيت المتطلبات
RUN pip install --upgrade pip &&     pip install -r requirements.txt

# تشغيل السيرفر
CMD ["gunicorn", "news_site.wsgi:application", "--bind", "0.0.0.0:8000"]
