# Use AWS public ECR to avoid Docker Hub rate limit
FROM public.ecr.aws/docker/library/python:3.9

WORKDIR /app
COPY . /app

RUN pip install -r requirements.txt

EXPOSE 5000

CMD ["python", "app.py"]
