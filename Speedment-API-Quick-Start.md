Here are a few examples of how you could use Speedment from your code. The API works well both for small Java applications and complex Java applications (e.g. with different class loaders, J2EE web servers etc.)

At the [end of this page](./Speedment-API-Quick-Start#database), you can see the structure of the underlying database and content of the different tables. Use this as a reference for the different examples.

### Easy initialization
```java
// A configuration-class is generated from the database.
HaresApplication haresApplication = new HaresApplicationBuilder()
            .withPassword("myPwd")
            .withSchema("hares")
            .build();
HareManager hares = haresApplication.getOrThrow(HareManager.class);
CarrotManager carrots = haresApplication.getOrThrow(CarrotManager.class);
HumanManager humans = haresApplication.getOrThrow(HumanManager.class);
```
Because Speedment cares about your passwords, secret stuff are never stored elsewhere and thus needs to be set manually.

The ```haresApplication``` variable holds the entire execution environment for the Speedment framework and you need this variable to run your application. The ```HaresApplication``` class makes up a pluggable component platform. You can plug in your own custom component implementations if you want to change how Speedment behaves. 

The ```hares``` variable is a reference to a ```HareManager ```. A Manager is an abstraction for a specific table in the underlying database. As you will see in the examples below, managers are of great importance.

### Easy persistence
```java
// A builder like pattern can be used to create an entity in a database.
Hare harry = hares.newEmptyEntity()
    .setName("Harry")
    .setColor("Gray")
    .setAge(3)
    .persist(hares);
```

The value of "harry" is:
```text
HareImpl { id = 1, name = Harry, color = Gray, age = 3 }
```
Note that the database created an id automatically and you got back the id automatically in the ```harry``` variable.

If there is an error when data is persisted (e.g. if you chose to set the id explicitly and that id was already used), an unchecked ```SpeedmentException``` is thrown. Catch the exception if you want to find out what went wrong.

### Easy querying
```java
// Large quantities of data can be reduced in-memory using predicates.
List<Hare> oldHares = hares.stream()
    .filter(h -> h.getAge() > 8)
    .collect(toList());
```
The value of "oldHares" is:
```text
[HareImpl { id = 3, name = Henry, color = Black, age = 9 }, 
 HareImpl { id = 7, name = perra, color = Gray, age = 48 }]
```

### Optimized key-value cache
```java
// Key-value searches are optimized in the background!
Optional<Hare> harry = hares.stream()
    .filter(NAME.equal("Harry"))
    .findAny();
```
The value of "harry" is:
```text
Optional[HareImpl { id = 1, name = Harry, color = Gray, age = 3 }]
```
Use the predicates that are built in (e.g using Hare.ID, Hare.NAME and Hare.AGE) for each Field and your performance will always stay on top. The query above, for example, will be translated to a SQL-query ```select id, name, age from hare where name = 'Harry'``` so that the stream only iterates over a minimum amount of rows.
    
### Entities are linked
```java
// Different tables form a traversable graph in memory.
Optional<Carrot> carrot = hares.stream()
    .filter(NAME.equal("Harry"))
    .flatMap(hares::findCarrots) // Carrot is a foreign key table.
    .findAny();
```
The value of "carrot" is:
```text
Optional[CarrotImpl { id = 1, name = The big one, owner = 1, rival = 3 }]
```

### Get Optional instead of ```null```
```java
// Find carrot with id=1 and use it in the example below
Carrot carrot = carrots.stream()
    .filter(Carrot.ID.equals(1))
    .findFirst().get();

// column "rival" can be null so we will
// get an Optional for free!
Optional<Hare> oHare = carrot.findRival();
```
The value of "oHare" is:
```text
Optional[HareImpl { id = 3, name = Henry, color = Black, age = 9 }]
```

### Easy multi-threading
```java
// Find all hares that share name with a human using multiple 
// threads.
hares.stream()
        .parallel()
        .filter(hare -> humans.stream()
                .filter(Human.NAME.equal(hare.getName()))
                .findAny().isPresent()
        ).forEach(System.out::println);
```
 
### Full access to transaction metadata
```java
// If an SQL storage engine is used, you may set up your own
// listener to obtain the actual transaction metadata.
Consumer<MetaResult<Hare>> metaListener = meta -> {
    meta.getSqlMetaResult().ifPresent(sql -> {
        System.out.println("sql = " + sql.getQuery());
        System.out.println("params = " + sql.getParameters());
        System.out.println("thowable = " + sql.getThrowable()
          .map(t -> t.getMessage())
          .orElse("nothing thrown :-) ")
        );
    });
};

Optional<Hare> harry = hares.newEmptyEntity()
    .setName("Harry")
    .setColor("Gray")
    .setAge(3)
    .persist(metaListener);
```
This will produce the following output:
```text
sql = insert into hares.hare(id, name, color, age) values (?, ?, ?, ?)
params = [null, Harry, Gray, 3]
thowable = nothing thrown :-) 
```
      
### Convert to JSON
```java
// Encode a hare to JSON format
 Human harry = humans.newEmptyEntity().setName("Harry");
 String one = JsonEncoder.allOf(humans).apply(harry);

// List all hares in JSON format
String many = humans.stream().collect(JsonCollector.toJson(allOf(humans)));
```
The value of "one" is
```text
{"id":null,"name":"Harry","color":null,"age":null}
```
The value of "many" is
```text
[{"id":1,"name":"Harry","color":"Gray","age":3}, 
 {"id":2,"name":"Henrietta","color":"White","age":2}]
```

A complete guide of the JSON output formatting capabilities is [available here](https://github.com/speedment/speedment/wiki/Formatting-your-output-as-JSON).


### Logging
Logging is supported by the application builder. 

```java
HaresApplication loggingApp = new HaresApplicationBuilder()
                .withPassword("myPwd")
                .withLoggingOf(STREAM)
                .withLoggingOf(PERSIST)
                .withLoggingOf(UPDATE)
                .withLoggingOf(REMOVE)
                .build();
```


#Database
```sql
mysql> explain hare;
+-------+-------------+------+-----+---------+----------------+
| Field | Type        | Null | Key | Default | Extra          |
+-------+-------------+------+-----+---------+----------------+
| id    | int(11)     | NO   | PRI | NULL    | auto_increment |
| name  | varchar(45) | NO   |     | NULL    |                |
| color | varchar(45) | NO   |     | NULL    |                |
| age   | int(11)     | NO   |     | NULL    |                |
+-------+-------------+------+-----+---------+----------------+

mysql> explain carrot;
+-------+-------------+------+-----+---------+----------------+
| Field | Type        | Null | Key | Default | Extra          |
+-------+-------------+------+-----+---------+----------------+
| id    | int(11)     | NO   | PRI | NULL    | auto_increment |
| name  | varchar(45) | NO   |     | NULL    |                |
| owner | int(11)     | NO   |     | NULL    |                |
| rival | int(11)     | YES  |     | NULL    |                |
+-------+-------------+------+-----+---------+----------------+

mysql> explain human;
+-------+-------------+------+-----+---------+----------------+
| Field | Type        | Null | Key | Default | Extra          |
+-------+-------------+------+-----+---------+----------------+
| id    | int(11)     | NO   | PRI | NULL    | auto_increment |
| name  | varchar(45) | NO   |     | NULL    |                |
+-------+-------------+------+-----+---------+----------------+

mysql> select * from hare;
+----+-----------+--------+-----+
| id | name      | color  | age |
+----+-----------+--------+-----+
|  1 | Harry     | Gray   |   3 |
|  2 | Henrietta | White  |   2 |
|  3 | Henry     | Black  |   9 |
|  4 | Olle      | Yellow |   8 |
|  5 | Olle2     | Yellow |   8 |
|  6 | Olle3     | Yellow |   8 |
|  7 | perra     | Gray   |  48 |
+----+-----------+--------+-----+

mysql> select * from carrot;
+----+--------------------+-------+-------+
| id | name               | owner | rival |
+----+--------------------+-------+-------+
|  1 | The big one        |     1 |     3 |
|  2 | Orange             |     1 |     2 |
|  3 | The small          |     2 |  NULL |
|  4 | The old and rotten |     3 |  NULL |
+----+--------------------+-------+-------+
ADD CONSTRAINT `carrot_owner_to_hare_id` FOREIGN KEY (`owner`) REFERENCES `hare` (`id`);
ADD CONSTRAINT `carrot_rival_to_hare_id` FOREIGN KEY (`rival`) REFERENCES `hare` (`id`);

mysql> select * from human;
+----+-------+
| id | name  |
+----+-------+
|  1 | Harry |
|  2 | Alice |
+----+-------+
```