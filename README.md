# Recruitment Task - BE application 

## GithubTaskTDH 

This is a backend application featuring a custom REST API powered by the GitHub API to fetch and manage data. Specific endpoint for GET method return all github repositories and branches information for given user, which are not forks.
The response scheme when user exists is:
Repository Name 
Owner Login
List of branches by name and their last commit sha
The response when user doesn't exist:
{
   "status":${responseCode}
   "message":${errorMessageWithExplanation}
}

Project classes are in one package according to acceptance criteria.

### Tech Stack
1. Build Tool: Graddle (Kotlin DSL)
2. Language: Java 25
2. Framework: Spring Boot 4.0.6
3. ORM: Hibernate
4. Testing: JUnit 5
5. Containerization: Docker
7. Architecture: REST API
8. External Services: GitHub API
9. Development OS: Ubuntu

### How to run using Docker - port 8080?

1. Build docker image:  
   `` 
   docker build -t githubTaskTDH:latest .
   ``
2. Run docker container:  
   ``
   docker run --name githubTaskTDH -d -p 8080:8080 GITHUB_TOKEN=your_token_here  githubTaskTDH:latest
   ``
3. If you want to close the application, stop and delete container:  
   ``
   docker rm -f githubTaskTDH
   ``
### How to run using Intellij IDEA?

1. Clone repository to your pc:  
   ``
   git clone https://github.com/thediamondhare/githubTaskTDH.git
   ``
2. Download and install jdk-21

3. Download and install apache-maven, version 3.8.5 or newer

4. Find java class in project githubTaskTDH:  
   src/main/java/pl/thediamondhare/githubTaskTDH/githubTaskTdhApplication.java

5. Run main method

## How to use application REST API?
Endpoint: /api/repositories/param
where param is given username

Available methods: GET