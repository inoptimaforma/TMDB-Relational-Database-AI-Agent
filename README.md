# TMDB Relational Database and Text-to-SQL AI Agent

## Project Overview

This individual project was developed for the Databases course. Its purpose is to design a normalized relational database using real-world movie data, perform SQL analysis, and implement a Text-to-SQL AI agent using Retrieval-Augmented Generation (RAG).

The system allows users to ask questions in natural language, generate SQL queries, and retrieve results directly from a MySQL database.

## Dataset

The project uses the publicly available TMDB 5000 Movie Dataset.

Source: https://www.kaggle.com/datasets/tmdb/tmdb-movie-metadata

Original files:

- `tmdb_5000_movies.csv`
- `tmdb_5000_credits.csv`

All database records are derived from the original dataset. No synthetic data was generated.

## Business Problems

1. **Movie Performance Analysis:** Which movies have the highest ratings and revenues?
2. **Actor Performance Analysis:** Which actors appear in the most movies, and what are the average ratings of their movies?
3. **Production Company Analysis:** Which production companies have produced the most movies, and which have the highest average movie revenues?
4. **Budget and Revenue Analysis:** Which movies generate the highest estimated profits and returns on investment?

## Database Design

The database is implemented in MySQL and consists of five normalized relational tables.

| Table | Number of Records |
|---|---:|
| movies | 4,803 |
| actors | 9,394 |
| production_companies | 5,047 |
| movie_actors | 23,589 |
| movie_companies | 13,677 |
| **Total** | **56,510** |

Each table contains more than 1,000 real-world records.

The database uses primary keys, foreign keys, composite primary keys, and many-to-many relationships.

### Entity-Relationship Diagram

![ER Diagram](ER_Diagram.png)

## SQL Implementation

The project includes:

- Seven analytical SQL queries
- Three additional indexes
- Four SQL views
- Four stored procedures
- JOIN operations
- Aggregation functions
- Primary and foreign key validation

## Text-to-SQL AI Agent

The AI agent uses Gemini API and ChromaDB to generate SQL queries from natural language questions.

The ChromaDB collection contains:

- Five database schema descriptions
- Seven question-to-SQL examples

The agent follows these steps:

1. Receive a natural language question.
2. Retrieve relevant schema information and SQL examples from ChromaDB.
3. Generate a MySQL query using Gemini.
4. Validate the generated SQL.
5. Execute the query using a read-only MySQL account.
6. Display the database results in Jupyter Notebook.

## Technologies

- Python 3.13
- pandas
- MySQL
- MySQL Workbench
- Jupyter Notebook
- Gemini API
- ChromaDB
- ONNX Runtime

## Installation and Execution

### 0. Download the dataset

Download the TMDB 5000 Movie Dataset from:

https://www.kaggle.com/datasets/tmdb/tmdb-movie-metadata

Create a `data` folder in the project directory and place
the following files inside it:

- tmdb_5000_movies.csv
- tmdb_5000_credits.csv

The processed datasets are generated automatically
when running the Jupyter Notebook.

### 1. Install dependencies

```bash
pip install -r requirements.txt
```

### 2. Prepare the database

Start MySQL Server and execute `schema.sql` in MySQL Workbench to create the database and its five tables.

### 3. Prepare the database objects

Execute the following SQL files in MySQL Workbench:

- `indexes.sql`
- `views.sql`
- `procedures.sql`

### 4. Configure read-only access

Create a MySQL user named `tmdb_reader` with SELECT privileges on the `tmdb_relational_db` database.

### 5. Run the notebook

Open `TMDB_Database_Project_Final.ipynb` in Jupyter Notebook.

Execute the cells in order to clean the dataset, populate the database, perform SQL analysis, and initialize the AI agent.

Enter the MySQL passwords and Gemini API key when requested.

### 6. Test the AI agent

Example questions:

- Which five movies have the highest ratings?
- Which ten actors appear in the most movies?
- Which five production companies have produced the most movies?
- Which five movies have the highest estimated profits?

## Limitations

- Actor analysis includes only the first five listed cast members per movie.
- Zero budget and revenue values are treated as missing.
- Movies without votes are excluded from rating calculations.
- Estimated profit is calculated as revenue minus production budget and does not represent actual net profit.
- AI-generated SQL may require verification.
- Gemini API requires an internet connection.

## Conclusion

The project integrates relational database design, data cleaning, SQL analysis, database indexing, stored procedures, views, and a Text-to-SQL AI agent.

The system demonstrates how natural language questions can be translated into SQL queries and answered using a structured relational database.

## Author

Zhamal — Individual Database Final Project

Course: Databases

Lecturer: Nargiza Zhumalieva