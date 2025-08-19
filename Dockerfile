# 1. 어떤 종류의 파이썬 환경을 기반으로 할지 선택합니다. (온실의 뼈대)
FROM python:3.9-slim-buster

# 2. 온실 안에서 작업할 기본 공간을 지정합니다.
WORKDIR /app

# 3. 필요한 부품 목록을 먼저 복사합니다.
COPY requirements.txt requirements.txt

# 4. 부품 목록을 보고, 필요한 모든 도구(라이브러리)를 설치합니다.
RUN pip install -r requirements.txt

# 5. 어플리케이션 코드 전체를 복사하여 온실 안에 배치합니다.
COPY . .

# 6. 온실이 완성되면, 외부와 통신할 내부 통신 포트를 지정합니다.
EXPOSE 8000

# 7. 컨테이너가 시작될 때, KAIROS 어플리케이션을 실행하는 최종 명령입니다.
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "app:app"]
