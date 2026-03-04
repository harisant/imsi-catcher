IMAGE_NAME=osmocombb
TAG=latest

build:
	docker build -t $(IMAGE_NAME):$(TAG) .

run:
	docker run --rm -it $(IMAGE_NAME):$(TAG)

clean:
	docker rmi $(IMAGE_NAME):$(TAG)
