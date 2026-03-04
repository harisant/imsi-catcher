IMAGE_NAME=osmocombb-img
TAG=v1

build:
	docker build -t $(IMAGE_NAME):$(TAG) .

run:
	docker run --rm -it $(IMAGE_NAME):$(TAG)

clean:
	docker rmi $(IMAGE_NAME):$(TAG)
