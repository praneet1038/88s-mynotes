# Pull and run minimal ubuntu base image on docker desktop

`docker pull ubuntu:noble-20261214`
`docker run -d --name ubuntu ubuntu:latest sleep infinity` 
Once the container runs with sleep infinity it can start and stop normally
Open interactive bash shell inside the ubuntu container
`docker exec -it ubuntu bash` 

