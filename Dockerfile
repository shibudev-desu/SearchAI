FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt /app/
RUN pip install -r requirements.txt
COPY app.py /app/
COPY README.md /app/
CMD [ "streamlit", "run", "app.py", "--server.address=0.0.0.0" ]
