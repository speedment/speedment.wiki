Here are a few examples of how you could use Speedment from your code:
### Easy initialization
```java
// A configuration-class is generated from the database.
new HelloSpeedment().configureDbmsPassword("MyReallySecretPassword").start();
```

### Easy persistence
```java
// A Builder-pattern can be used to create an entity in a database.
Optional<Hare> harry = Hare.builder()
    .setName("Harry")
    .setColor("Gray")
    .setAge(3)
    .persist();
```

### Easy querying
```java
// Large quantities of data can be reduced in-memory using predicates.
List<Hare> oldHares = Hare.stream()
    .filter(h -> h.getAge() > 8)
    .collect(toList());
```

### Optimised key-value cache
```java
// Key-value searches are optimised in the background!
Optional<Hare> harry = Hare.stream()
    .filter(h -> "Harry".equals(h.getName()))
    .findAny();
```
    
### Entities are linked
```java
// Different tables form a traversable graph in memory.
Optional<Carrot> carrot = Hare.stream()
    .filter(NAME.equal("Harry"))
    .flatMap(Hare::carrots) // Carrot is a foreign key table.
    .findAny();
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
A complete guide of the output formatting capabilities is [available here](https://github.com/speedment/speedment/wiki/Formatting-your-output-as-JSON).