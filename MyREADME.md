# Hackathon Starter. Software Re-Engineering & Static Analysis

This repository contains the re-engineering analysis of the open-source project **Hackathon Starter**, performed as part of a Software Re-Engineering assignment.

The project was containerized using Docker and analyzed using SonarQube to identify maintainability issues and code smells.

---

## 1. Original Project

**Repository:** https://github.com/sahat/hackathon-starter  
**Language:** JavaScript, Node.js  
**Architecture:** Express.js application with authentication, routing, controllers, models, and middleware structure.

Hackathon Starter is a production-ready Node.js application that includes:

- Authentication modules  
- Session handling  
- Middleware configuration  
- Database integration with MongoDB  
- Modular controller and routing architecture  

The project contains more than 5,000 lines of structured source code and satisfies the assignment requirement of meaningful architecture and size.

---

# 2. Dockerization

## 2.1 Prerequisites

- Docker installed and running  
- MongoDB Atlas connection string  
- `.env` file configured with required environment variables  

---

## 2.2 Dockerfile

Create a `Dockerfile` in the root directory:

```
FROM node:24-alpine

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install --production

COPY . .

EXPOSE 8080

CMD ["npm", "start"]
```

---

## 2.3 .dockerignore

Create a `.dockerignore` file:

```
node_modules
.git
.gitignore
Dockerfile
README.md
.env
```

---

## 2.4 Build Docker Image

From the project root:

```
docker build -t hackathon-starter .
```

Expected result:

- Image builds successfully  
- No dependency errors  

---

## 2.5 Run Docker Container

```
docker run --rm -p 8080:8080 --env-file .env hackathon-starter
```

Application will be available at:

```
http://localhost:8080
```

Expected outcome:

- Container starts without crash  
- MongoDB Atlas connection established  
- Application loads successfully in browser  

---

# 3. SonarQube Setup and Analysis

## 3.1 Run SonarQube via Docker

Pull and run SonarQube:

```
docker pull sonarqube:community
```

```
docker run -d --name sonarqube -p 9000:9000 sonarqube:community
```

Access dashboard:

```
http://localhost:9000
```

Default credentials:

- Username: admin  
- Password: admin  

Change password after first login.

---

## 3.2 Create Project in SonarQube

1. Select **Create Project**  
2. Choose **Manually**  
3. Set:
   - Project Key: `hackathon-starter`  
   - Project Name: `Hackathon Starter Analysis`  
4. Generate authentication token  

Save the token securely.

---

## 3.3 Configure SonarScanner

Install scanner locally:

```
npm install --save-dev sonar-scanner
```

Create `sonar-project.properties` in root directory:

```
sonar.projectKey=hackathon-starter
sonar.projectName=Hackathon Starter Analysis
sonar.projectVersion=1.0

sonar.sources=.
sonar.sourceEncoding=UTF-8

sonar.exclusions=**/node_modules/**,**/public/**

sonar.host.url=http://localhost:9000
sonar.login=YOUR_GENERATED_TOKEN
```

Replace `YOUR_GENERATED_TOKEN` with the generated token.

---

## 3.4 Run Analysis

From project root:

```
npx sonar-scanner
```

Expected outcome:

- 140+ files indexed  
- 50+ JavaScript files analyzed  
- Analysis completes successfully  
- Issues visible on SonarQube dashboard  

---

# 4. Analysis Results Summary

After executing static analysis:

- Total Code Smells: 70  
- Maintainability Rating: D  
- Technical Debt: ~6 hours  
- Minor Issues: 26  
- Major Issues: 35  
- Critical Issues: 9  

Most frequent issues included:

- Optional chaining modernization rules  
- High cognitive complexity  
- Negated condition readability issues  

Most affected files:

- `passport.js`  
- `token-revocation.js`  
- `ai-agent.js`  

These results indicate moderate maintainability debt concentrated in authentication and logic-heavy modules.

---

# 5. CI/CD Integration Example

SonarQube can be integrated into CI pipelines such as GitHub Actions.

Example workflow:

```
name: SonarQube Analysis

on:
  push:
    branches:
      - main

jobs:
  sonar:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Install dependencies
        run: npm install

      - name: Run SonarQube Scan
        run: npx sonar-scanner
        env:
          SONAR_TOKEN: ${{ secrets.SONAR_TOKEN }}
```

This ensures:

- Automatic quality checks  
- Quality Gate enforcement  
- Prevention of new technical debt introduction  

---

# 6. Repository Structure

This repository contains:

- Forked open-source project  
- Dockerfile  
- .dockerignore  
- Sonar configuration  
- README with execution steps  
- Static analysis documentation  

---

# 7. Conclusion

This project demonstrates a complete software re-engineering workflow:

1. Environment containerization  
2. Static code analysis  
3. Maintainability evaluation  
4. Technical debt quantification  
5. CI/CD integration planning  

The objective was not only to execute tools but to critically assess long-term maintainability risks in a real-world Node.js application.
