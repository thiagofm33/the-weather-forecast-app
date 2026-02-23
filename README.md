# README

## Tool Versions

- Ruby 4.0.1
- Rails 8.1.2
- Node 24.13.1
- Yarn 1.22.22

## Pages

- [About the App's Development](docs/about-the-development.md);

## Running the application

1. `docker build -t forecast-app .`;
2. `docker run -p 3000:3000 --name=the-forecast-app forecast-app`;
3. `docker exec -it the-forecast-app bash`;
4. Inside the container: `bin/dev`;
3. Access http://locahost:3000.

## TODO

- [ ] Configure `docker compose`;
- [ ] Ajust existing tests;
- [ ] Write missing tests;
- [ ] Highlight the boxes with the min and the max temperature values;
- [ ] Submit the search form when the users presses "enter";
- [ ] Add more details to the `.md` files;
