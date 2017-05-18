Having covered basic Speedment code generation and application logic in previous tutorials, this tutorial builds on that knowlede to showcase how to create a REST API to a Speedment application using Spring.

## Step 1: Setup the database
The Sakila database can be downloaded [here](https://dev.mysql.com/doc/index-other.html). Installation instructions are [here](https://dev.mysql.com/doc/sakila/en/sakila-installation.html).

## Step 2: Create a new Maven project
As in previous tutorials, create a new Java 8 Maven project and the Speedment dependencies to the `pom.xml`-file. For this tutorial we also add the spring framework dependencies. In the following we assume a MySQL database since the Sakila database linked above is MySQL. 

```xml
<parent>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-parent</artifactId>
    <version>1.5.2.RELEASE</version>
</parent>

<build>
    <plugins>
        ...
        <plugin>
            <groupId>com.speedment</groupId>
            <artifactId>speedment-maven-plugin</artifactId>
            <version>3.0.9</version>
        </plugin>
        <plugin>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-maven-plugin</artifactId>
        </plugin>
        ...
    </plugins>
</build>
<dependencies>
    ...
    <dependency>
        <groupId>com.speedment</groupId>
        <artifactId>runtime</artifactId>
        <version>3.0.9</version>
        <type>pom</type>
    </dependency>
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <version>5.1.39</version>
    </dependency>
    <dependency>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
    ...
</dependencies>
```

## Step 3: Spring integration 

The starting point of a Spring based application is the `SpringApplication.run` method. The following main class is all that is needed to bootstrap the application.

```java
@SpringBootApplication
public class Main {
    public static void main(String[] args) throws UnsupportedEncodingException, FileNotFoundException {
        SpringApplication.run(Main.class, args);
    }
}
```

To add any meaningful functionality to the application, we start out with creating the `RestController`. Using Spring annotations, we declare a class that will manage the server side of the REST end points for films. The controller defines four different end points; the list of all films (`/`), film lookup by ID (`/{id}`), film lookup via any actor having a given name (`/byactor/{actorName}`), film lookup grouped on actor names (`/byactors/{actorName}`) and filtered on an actor name part.

```java
@RestController
@RequestMapping("/film")
public class FilmsController {
    private final Logger logger = LoggerFactory.getLogger(this.getClass());

    private final FilmActorManager filmActors;
    private final ActorManager actors;
    private final FilmManager films;

    public FilmsController(SakilaApplication app) {
        films = app.getOrThrow(FilmManager.class);
        filmActors = app.getOrThrow(FilmActorManager.class);
        actors = app.getOrThrow(ActorManager.class);
    }

    @GetMapping("")
    List<Film> getFilms() {
        return films.stream().collect(toList());
    }

    @GetMapping("{id}")
    Film getFilmById(@PathVariable int id) {
        return films.stream().filter(Film.FILM_ID.equal(id)).findAny().orElse(null);
    }

    @GetMapping("byactor/{actorName}")
    List<Film> getFilmByActor(@PathVariable String actorName) {
        Integer actorId = actors.stream()
                .filter(Actor.LAST_NAME.equalIgnoreCase(actorName))
                .mapToInt(Actor.ACTOR_ID.getter())
                .boxed()
                .findAny()
                .orElse(null);

        return actorId == null ? emptyList() : filmActors.stream()
                .filter(FilmActor.ACTOR_ID.equal(actorId))
                .map(f -> f.findFilmId(films))
                .collect(toList());
    }

    @GetMapping("byactors/{actorName}")
    Map<String, List<String>> getFilmByActors(@PathVariable String actorName) {
        Set<Integer> actorIds = actors.stream()
                .filter(Actor.LAST_NAME.containsIgnoreCase(actorName).or(Actor.FIRST_NAME.containsIgnoreCase(actorName)))
                .mapToInt(Actor.ACTOR_ID.getter())
                .distinct()
                .boxed()
                .collect(toSet());

        return actorIds.isEmpty() ? Collections.EMPTY_MAP : filmActors.stream()
                .filter(FilmActor.ACTOR_ID.in(actorIds))
                .collect(
                        groupingBy(actors.finderBy(FilmActor.ACTOR_ID).andThen(a -> a.getFirstName() + " " + a.getLastName()),
                                mapping(
                                        films.finderBy(FilmActor.FILM_ID).andThen(GeneratedFilm::getTitle),
                                        toList()
                                )
                        )
                );
    }
}
```

As seen in the constructor of the controller, it relies on an instantiated Speedment `SakilaApplication`. Without any further instructions of how to do so, the Spring framework would try to instantiate such an object before creating the controller. As seen in previous tutorials, the Speedment application is created using a builder pattern and in order to tell Spring how to do that we create a configuration class. In the configuration class we also supply a JSON formatting builder which will be used by Spring when JSON encoding the returned data structures from the controller class above. The application would work without it, but adding a formatter allows us to customize the formatting and for this tutorial we want indented JSON.

```java
@Configuration
public class Setup {
    @Bean
    public SakilaApplication createApplication() {
        final SakilaApplicationBuilder applicationBuilder = new SakilaApplicationBuilder()
                .withPassword("MyPassword");
        return applicationBuilder.build();
    }

    @Bean
    public Jackson2ObjectMapperBuilder jacksonBuilder() {
        return new Jackson2ObjectMapperBuilder().indentOutput(true);
    }
}
```

Having a Main method as an executional starting point, a Controller for the logic behind the REST API and a Configuration class for setting things up, everything is provided for Spring to determine runtime dependencies and start an HTTP server that exposes our API to clients.

### Example output

Querying for a single film by its ID can be done as follows.

```
curl http://localhost:8080/film/14

{
  "filmId" : 14,
  "title" : "ALICE FANTASIA",
  "description" : {
    "present" : true
  },
  "releaseYear" : {
    "present" : true
  },
  "languageId" : 1,
  "originalLanguageId" : {
    "present" : false
  },
  "rentalDuration" : 6,
  "rentalRate" : 0.99,
  "length" : {
    "asInt" : 94,
    "present" : true
  },
  "replacementCost" : 23.99,
  "rating" : {
    "present" : true
  },
  "specialFeatures" : {
    "present" : true
  },
  "lastUpdate" : 1139979822000
}
```

Asking for all films featuring an actor with the last name Ball will yield a long list of films which we here abbreviate by means of `grep`ing for the film titles.
```
curl -s http://localhost:8080/film/byactor/ball | grep title
  "title" : "ALONE TRIP",
  "title" : "ANGELS LIFE",
  "title" : "ANTITRUST TOMATOES",
  "title" : "BALLOON HOMEWARD",
  "title" : "BINGO TALENTED",
  "title" : "BIRDCAGE CASPER",
  "title" : "BRIGHT ENCOUNTERS",
  "title" : "CABIN FLASH",
  "title" : "CAT CONEHEADS",
  "title" : "COMANCHEROS ENEMY",
  "title" : "DESERT POSEIDON",
  "title" : "DESPERATE TRAINSPOTTING",
  "title" : "EXTRAORDINARY CONQUERER",
  "title" : "GHOST GROUNDHOG",
  "title" : "GREEDY ROOTS",
  "title" : "HILLS NEIGHBORS",
  "title" : "HOTEL HAPPINESS",
  "title" : "HUNTER ALTER",
  "title" : "JADE BUNCH",
  "title" : "KING EVOLUTION",
  "title" : "LOVERBOY ATTACKS",
  "title" : "MAGNIFICENT CHITTY",
  "title" : "MASK PEACH",
  "title" : "NATURAL STOCK",
  "title" : "NONE SPIKING",
  "title" : "PATRIOT ROMAN",
  "title" : "PERDITION FARGO",
  "title" : "SCARFACE BANG",
  "title" : "SENSE GREEK",
  "title" : "TRAMP OTHERS",
  "title" : "TROUBLE DATE",
  "title" : "UNFAITHFUL KILL",
  "title" : "WIND PHANTOM",
```

The output from the lookup of films by several actors is more brief, so for example listing the films of actors called Aykroyd yields the following result.

```
curl -s http://localhost:8080/film/byactors/Akroyd
 
{
  "KIRSTEN AKROYD" : [ "BOULEVARD MOB", "BRAVEHEART HUMAN", "BUCKET BROTHERHOOD", "BUGSY SONG", "CASABLANCA SUPER", "CHARADE DUFFEL", "DANGEROUS UPTOWN", "DEVIL DESIRE", "FRISCO FORREST", "GRINCH MASSAGE", "HOURS RAGE", "HURRICANE AFFAIR", "IMAGE PRINCESS", "ISHTAR ROCKETEER", "LABYRINTH LEAGUE", "LEAGUE HELLFIGHTERS", "MADIGAN DORADO", "MADNESS ATTACKS", "MAGIC MALLRATS", "MAKER GABLES", "MASSAGE IMAGE", "MEMENTO ZOOLANDER", "NECKLACE OUTBREAK", "PATHS CONTROL", "PLUTO OLEANDER", "PRIVATE DROP", "RAIDERS ANTITRUST", "REUNION WITCHES", "SKY MIRACLE", "SPEAKEASY DATE", "STAGECOACH ARMAGEDDON", "TIES HUNGER", "USUAL UNTOUCHABLES", "WORST BANGER" ],
  "DEBBIE AKROYD" : [ "APOLLO TEEN", "CLUB GRAFFITI", "FAMILY SWEET", "FLINTSTONES HAPPINESS", "GALAXY SWEETHEARTS", "GLORY TRACY", "HALF OUTFIELD", "HEDWIG ALTER", "HOLIDAY GAMES", "HOUSE DYNAMITE", "MONEY HAROLD", "OPPOSITE NECKLACE", "PEAK FOREVER", "PIANIST OUTFIELD", "PILOT HOOSIERS", "PRESIDENT BANG", "RANDOM GO", "REDEMPTION COMFORTS", "SONG HEDWIG", "SPIKING ELEMENT", "STEPMOM DREAM", "SUNDANCE INVASION", "VICTORY ACADEMY", "WORLD LEATHERNECKS" ],
  "CHRISTIAN AKROYD" : [ "BACKLASH UNDEFEATED", "BETRAYED REAR", "CAPER MOTIONS", "CATCH AMISTAD", "CHANCE RESURRECTION", "CONFUSED CANDLES", "CUPBOARD SINNERS", "DIVIDE MONSTER", "DOOM DANCING", "DOORS PRESIDENT", "DRIVER ANNIE", "FEATHERS METAL", "FIRE WOLVES", "HILLS NEIGHBORS", "HOME PITY", "INNOCENT USUAL", "JAWBREAKER BROOKLYN", "LUKE MUMMY", "MAGNOLIA FORRESTER", "MAIDEN HOME", "MAKER GABLES", "MILLION ACE", "MOURNING PURPLE", "NUTS TIES", "OKLAHOMA JUMANJI", "OPERATION OPERATION", "PRINCESS GIANT", "RESERVOIR ADAPTATION", "SABRINA MIDNIGHT", "SINNERS ATLANTIS", "STREETCAR INTENTIONS", "SUBMARINE BED" ]
```