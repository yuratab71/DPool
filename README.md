# - DPool:

Simple object pool and arena(bump) allocators, for my personal needs
Single .c file and .h file

# Setup
```bash
bear -- make Build

```

# - Usage:
- Object Pool
```c
#include "dpool.h"

DPool pool;

dpool_init_pool(&pool, 128, sizeof(YourStruct));

YourStruct *data = dpool_alloc(&pool);

// ...

dpool_free(data);

dpool_free_pool(&pool);

```
- Bump allocator, use 16 byte alignment
```c
#include "dpool.h"

DBump bump;
dbump_init(&bump, 128 * 3);

YourStruct *data = dbump_alloc(&pool, sizeof(YourStruct));

// ...

dbump_reset(&bump);

dbump_free(&bump);

```
