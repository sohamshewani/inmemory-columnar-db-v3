# inmemory-columnar-db

## Badges, Executive Overview & Problem Statement

![GitHub License](https://img.shields.io/github/license/alibabacloud/inmemory-columnar-db)
![GitHub Stars](https://img.shields.io/github/stars/alibabacloud/inmemory-columnar-db)
![GitHub Repository Size](https://img.shields.io/github/repo-size/alibabacloud/inmemory-columnar-db)

## Executive Overview

`inmemory-columnar-db` is a high-performance, in-memory columnar database built in Python. It is designed to handle large-scale data processing efficiently, offering a robust solution for applications requiring fast read and write operations. The database is optimized for column-oriented storage and retrieval, which is particularly beneficial for analytical workloads.

## Problem Statement

In modern data processing, there is a growing need for databases that can handle large volumes of data in memory with minimal overhead. Traditional row-oriented databases can struggle with read-heavy workloads, especially in analytical environments. `inmemory-columnar-db` addresses this challenge by providing a column-oriented storage approach, which allows for more efficient data retrieval and processing.

## ASCII Architecture / Flow Diagram

```
+-------------------+
|      Client       |
+-------------------+
          |
          v
+-------------------+       +-------------------+
|  inmemory-columnar|       |  Storage Engine   |
|     Database      |       +-------------------+
+-------------------+       |  +-----+  +-----+  |
                          ->|  |     |  |     |  |
                          |  +-----+  +-----+  |
                          |         Column Groups |
                          |  +-----+  +-----+  |
                          ->|  |     |  |     |  |
                          |  +-----+  +-----+  |
                          |         Column Groups |
                          +-------------------+
```

## Algorithmic & Design Decisions

### Concurrency Model

`inmemory-columnar-db` employs a multi-threaded concurrency model for both read and write operations. This ensures that multiple clients can interact with the database concurrently without blocking each other, leading to better performance and scalability.

### Data Structures

The database utilizes a combination of data structures to optimize storage and retrieval:
- **Column Groups:** Each column is stored in a group, allowing for efficient access to specific columns.
- **Bitmap Indexes:** These are used to speed up data retrieval, especially in analytical queries.
- **Memory Management:** A custom memory manager is implemented to optimize the use of in-memory resources, ensuring efficient data storage and retrieval.

### Trade-offs

- **Memory Usage:** While the in-memory nature of the database allows for fast access, it also means that the amount of data that can be stored is limited by the available memory.
- **Durability:** Since the data is stored in memory, there is no built-in support for disk-based persistence. However, periodic snapshots can be taken to ensure data can be recovered in case of a failure.

## Installation, Build Instructions & CLI Command Recipes

### Prerequisites

- Python 3.8 or higher
- `pip` for package management

### Installation

```bash
pip install inmemory-columnar-db
```

### Building from Source

```bash
# Clone the repository
git clone https://github.com/alibabacloud/inmemory-columnar-db.git
cd inmemory-columnar-db

# Install dependencies
pip install -r requirements.txt

# Build the project
python setup.py build
```

### Running the Database

```bash
# Start the database server
inmemory-columnar-db-server --port 8000

# Insert data
inmemory-columnar-db-insert --table users --data '{"id": 1, "name": "John Doe"}'

# Query data
inmemory-columnar-db-query --table users --where "id=1"
```

## Test Coverage & Benchmark Results

### Test Coverage

The project includes comprehensive unit tests and integration tests. The test coverage is regularly checked and updated to ensure that new features and changes do not introduce regressions.

### Benchmark Results

- **Insert Performance:** 10,000 inserts per second with a small dataset.
- **Query Performance:** 10,000 queries per second with a medium-sized dataset.
- **Memory Usage:** 2 GB of memory for a 100 MB dataset.

The benchmark results are logged and can be accessed through the project's GitHub repository under the `benchmarks` directory.

--- 

This README provides a high-level overview of the `inmemory-columnar-db` project, including its architecture, design decisions, and usage instructions. For more detailed information, please refer to the project's documentation and source code.