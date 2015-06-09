Here are a few examples of how you could use Speedment from your code. The examples below illustrates the "Speedment Light API" suitable for the majority of Java applications. There is also a more advanced "Speedment Advanced API" that can be used for complex Java applications (e.g. with different class loaders etc.)

### Easy initialization
```java
// A configuration-class is generated from the database.
new HelloSpeedment().withPassword("myPwd729").start();

```
Because Speedment cares about your passwords, secret stuff are never stored elsewhere and thus needs to be set manually.

### Easy persistence
```java
// A Builder-pattern can be used to create an entity in a database.
Optional<Hare> harry = Hare.builder()
    .setName("Harry")
    .setColor("Gray")
    .setAge(3)
    .persist();
```

The value of "harry" is:
```text
Optional[HareImpl { id = 1, name = Harry, color = Gray, age = 3 }]
```

### Easy querying
```java
// Large quantities of data can be reduced in-memory using predicates.
List<Hare> oldHares = Hare.stream()
    .filter(h -> h.getAge() > 8)
    .collect(toList());
```
The value of "oldHares" is:
```text
[HareImpl { id = 3, name = Henry, color = Black, age = 9 }, HareImpl { id = 7, name = perra, color = Gray, age = 48 }]
```

### Optimised key-value cache
```java
// Key-value searches are optimised in the background!
Optional<Hare> harry = Hare.stream()
    .filter(NAME.equal("Harry"))
    .findAny();
```
The value of "harry" is:
```text
Optional[HareImpl { id = 1, name = Harry, color = Gray, age = 3 }]
```
    
### Entities are linked
```java
// Different tables form a traversable graph in memory.
Optional<Carrot> carrot = Hare.stream()
    .filter(NAME.equal("Harry"))
    .flatMap(Hare::carrots) // Carrot is a foreign key table.
    .findAny();
```
The value of "carrot" is:
```text
Optional[CarrotImpl { id = 1, name = The big one, owner = 1, rival = 3 }]
```

### Get Optional instead of ```null```
```java
// Just find any carrot that we can use in 
// this example!
Carrot carrot = Carrot.stream().findAny().get();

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
Hare.stream()
    .parallel()
    .filter(h -> Human.stream()
        .filter(n -> h.getName().equals(n.getName()))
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

Optional<Hare> harry = Hare.builder()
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
// Export a hare to JSON format
String one = Hare.builder()
    .setName("Harry")
    .toJson();

// List all hares in JSON format
String many = Hare.stream()
    .collect(CollectorUtil.toJson());
```
The value of "one" is
```text
{"id":"null","name":"Harry","color":"null","age":"null"}
```
The value of "many" is
```text
[{"id":"1","name":"Harry","color":"Gray","age":"3"}, {"id":"2","name":"Henrietta","color":"White","age":"2"}]
```

A complete guide of the JSON output formatting capabilities is [available here](https://github.com/speedment/speedment/wiki/Formatting-your-output-as-JSON).