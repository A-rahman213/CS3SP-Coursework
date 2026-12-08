# Blogger: A simple blogging site
Blogger is a website that mimics the function of a blog site. This site is to demonstrate the knowledge learnt in labs and to deliver on the CS3SP coursework
## How to run
1. Clone this repo
2. Select a branch
(note: main branch is the unsecured version, security-patch is the secured version) 
3. Create a .env file in the project root and copy this in:
```
MYSQL_ROOT_PASSWORD=JumpingJacksAndRabbits
MYSQL_DATABASE=appdb
MYSQL_USER=appuser
MYSQL_PASSWORD=HouseHereThere

DB_HOST=db
DB_NAME=appdb
DB_USER=appuser
DB_PASSWORD=HouseHereThere   
```
(note: copying a .env into a production is a terrible practise, should only be done in testing)

4. Build and run the docker container: `docker compose up --build`

## Building the Database
The project folder contains two databases: one is empty and the other contains an example of the blog in use
1. Head to `http://localhost:8081`
2. Log in with `username: $DB_USER - password: $DB_PASSWORD`
3. Import either of the databases via `Import > Choose File:`
4. Now head to `http://localhost:8080/main.php`
