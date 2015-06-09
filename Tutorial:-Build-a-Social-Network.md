# Tutorial: Build a Social Network
This is a short laboration to get to know Speedment. The goal of the laboration is to give you an insight of how easy and fast you can write applications with Java 8 and Speedment, without the hazzle of writing SQL queries. To illustrate this we have chosen to build a server for an image-sharing network. The server will respond to request over a standard http protocol and make sure that the users of the site can browse a flow of pictures and find interesting people to follow.

## Prerequisites
To use the lab you will need the following:
* A server running MySQL
* Your favorite IDE
* Maven
* JDK 8+

## Description
The Social Photo Network is a stand-alone app that users can download to share low-resolution images with each other. In the app, the user can set a profile photo, browse a flow of pictures, find other people, follow interesting authors and upload their own creations. Each operation is sent to a server running Speedment using a standard http-request. The server decodes the request, authenticates the user, makes any changes to the database and then returns a result. If the result is anything other than a boolean, JSON is used to encode the result.

![An overview of the complete solution.](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/socialnetwork/socialnetwork_overview.png)

The blue rectangle illustrate what is covered in this tutorial.

A description of the API used by the server and client is available at the following adress. This goal in this lab is to implement each operation as specified by this documentation.

[Link to the Social Photo Network API](https://github.com/Pyknic/SocialPhotoNetworkServer/wiki/API)

## Setup
Before we get started with the actual coding, we will need to set a few things up.

### The database
Speedment is the perfect tool when you have an existing SQL database that you want to build a new java application for. To illustrate how easy this is, we will setup the SQL structure by loading it from an existing database dump. It can be downloaded here:

[Link to the database (.sql) setup file](https://github.com/Pyknic/SocialPhotoNetworkServer/blob/master/src/main/resources/schema.sql)

The name of the schema is `"socialnetwork"`. For the sake of this example, we will assume that the database is located at "localhost" with the username "root" and no password. This might of course be different in your case.

### The graphical client
To try out our solution, we have prepared a graphical client that can be used to log onto the network, browse around for interesting pictures and also publish new photos.

![A screenshot of the Social Photo Network client.](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/socialnetwork/socialnetwork.png)

The client is also available open source and we recommend you to use it to make sure your server is working correctly.

[Link to the clients GitHub page](https://github.com/Pyknic/SocialPhotoNetworkClient)

The client executable can be downloaded from the GitHub-page. This is also where you will find the source code of the app if you are interested. The client application is not covered by this lab, however.

To upload pictures, simply drag and drop them into the application.

### The server project
The last step before we can start coding is to create the Speedment project. To make this process easier, we have prepared a blank server for you to start with. The server can be found here:

[Link to the server project on GitHub](https://github.com/Pyknic/SocialPhotoNetworkServer)

The first thing you will notice if you open the pom.xml-file is that there are two dependencies. Speedment is of course required to generate files from the database and to model the database in the memory. The other dependency is the "NanoHttpd"-file that acts as a basic http-server for out project.

We have prepared some files to the lab in advance so your project view will probably look something like this:
![A screenshot of the IDE before code generation](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/before_generation.png)

Four files have been provided to help you get started. The first file, `Generate.java`, is a shortcut for running the Speedment GUI on the current project. We will come back to this file in a moment. The second file, `Server.java`, is the entry-point of our program and the file where we will write our business logic. As you can see, the file already contains empty shells for the methods defined in the social photo network API. The third file, `ServerAPI.java`, is an interface for the same API methods that `Server` implements. Finally, `ServerBase.java` is a helper class for receiving http requests can delegating them to the correct API method.

## Generating code
Not when the project is setup it is time to connect to our database and generate some code. Clean and build the entire server project so that all the dependencies are downloaded from the Maven central and then execute the `Generate.java`-file. It should start the GUI.

A complete guide for using the GUI [is available here](https://github.com/speedment/speedment/wiki/Tutorial:-Get-started-with-the-GUI) if you encounter any problems.

## Implementing the API
Now when all the files have been generated, we can get started with the real fun! It is time to gritty ourselves with some actual coding. Below is a roadmap to the different API-commands we are going to implement.

* [Initalisation](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#initalisation)
* [Register](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#register)
* [Login](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#login)
* [Self](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#self)
* [Upload](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#upload)
* [Find](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#find)
* [Follow](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#follow)
* [Browse](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#browse)
* [Update](https://github.com/speedment/speedment/wiki/Tutorial:-Build-a-Social-Network#update)

### Initalisation
First of, we need to initalise Speedment. To do this, open up the `Server.java`-file and define a new default constructor.
```java
⋮
/**
 *
 * @author Emil Forslund
 */
public class Server extends ServerBase {

    protected final Random random = new SecureRandom();

    public Server() {
        new SocialnetworkApplication().start();
    }

    @Override
    public String onRegister(String mail, String password) {
        // TODO: Write register function.
        return "false";
    }

    ⋮
```

The `SocialnetworkApplication-class` is generated by Speedment and will do all the ugly initalising and database connecting for us. Great! The next step is to write some business logic.

In our social network, users should be able to login and maintain a session during their stay. To avoid sending the user credentials multiple times, we will generate a session key when the user log in and keep a reference to it on the server. To do this, we define a simple `HashMap`.
```java
⋮
    protected final Random random = new SecureRandom();
    private final Map<String, Long> sessions;

    public Server() {
        new SocialnetworkApplication().start();
        sessions = new HashMap<>();
    }

    private String createSession(User user) {
        final String key = nextSessionId();
        sessions.put(key, user.getId());
        return key;
    }

    @Override
    public String onRegister(String mail, String password) {
        // TODO: Write register function.
        return "false";
    }
    ⋮
```
The User-object that we take as a parameter is one of the newly generated entity classes. The `nextSessionId()`-method is just a convinient method supplied to get started more quickly and can be find at the bottom of the `Server.java`-file.

The next step is to create method for veryfing that a user is logged in. The easy way out would be to just check if a supplied key exists in the map, butsince we might need more information about the user, we can just as well do a search and locate the correct User object in the Speedment graph. To do this, we use the Java 8-stream API.
```java
    ⋮
    private String createSession(User user) {
        final String key = nextSessionId();
        sessions.put(key, user.getId());
        return key;
    }

    private Optional<User> getLoggedIn(String key) {
        return Optional.ofNullable(sessions.get(key))
            .flatMap(id -> User.stream()
                .filter(UserField.ID.equal(id))
                .findAny()
            );
    }

    @Override
    public String onRegister(String mail, String password) {
        // TODO: Write register function.
        return "false";
    }
    ⋮
```
We find the current session using `sessions.get()`, we wrap it in a Java 8 Optional and if it exists, we stream the `User` table for a match and returns it.

### Register
Now we have the infrastructure in place for creating our first API command. Since the "Register"-command is the first to be called when the user visit the social network, we begin with that.

To create a new entity in the database, we begin with creating abuilder for that table, fill in all the mandatory information and then call `persist()`. The social network API also requires us to return a session key if the operation succeeded, else the string "false". For an example, if a user already exists with the specified mail adress, the operation should fail and "false" should be returned. We don't have to worry about that though. Since the `mail`-column in the database is unique, Speedment will do that for us.
```java
    ⋮
    @Override
    public String onRegister(String mail, String password) {
        // TODO: Write register function.
        return User.builder()
            .setMail(mail)
            .setPassword(password)
            .persist()
            .map(this::createSession)
            .orElse("false");
    }
    ⋮
```
Since the `persist()`-method returns an `Optional`, we can spin off the result and map it to a session key, or, return `false` if it wasn't present.

Now would be a good time to start the server and try it out with the client. The client is predefined to access a server at `localhost`. If you are trying this out at an external host, modify the `settings.properties`-file in the root of the client project to access the IP-adress of your server.

### Login
The login command is very basic. We filter a stream based on the `User`-table by the specified mail and password, and if we get a match, we create a session and return the key.
```java
    ⋮
    @Override
    public String onLogin(String mail, String password) {
        // TODO: Write login function.
        return User.stream()
            .filter(UserField.MAIL.equalIgnoreCase(mail))
            .filter(UserField.PASSWORD.equal(password))
            .findAny()
            .map(this::createSession)
            .orElse("false");
    }
    ⋮
```
As you can see, we use the same trick as in the last command with a map followed by an `orElse`.

### Self
This command is also very easy to implement. When the user logs into the network or opens the profile page, this command will be called to retrieve a `json`-encoded string with all the information about the currently logged in user. Since we already have a method for finding the current user (remember `getLoggedIn()` we wrote earlier?), this will go fast. The somethat tricky part is to encode the retreived entity object into json. Luckily for us, Speedment has a utility method for this called `toJson()`.
```java
    ⋮
    @Override
    public String onSelf(String sessionKey) {
        // TODO: Write self function.
        return getLoggedIn(sessionKey)
            .map(User::toJson)
            .orElse("false");
    }
    ⋮
```

If you run the client and study the packages sent as a result of the `Self`-command you will notice that even the password of a user is transmittet! As this is not very safe, we will create a custom formatter to remove the `password` field from the stream.
```java
    ⋮
    @Override
    public String onSelf(String sessionKey) {
        // TODO: Write self function.
        return getLoggedIn(sessionKey)
            .map(u -> Json.allFrom(UserManager.get())
                .remove(UserField.PASSWORD)
                .build(u)
            )).orElse("false");
    }
    ⋮
```

If you are really anxious about what you send over the network you can even implement your own mapping functions in the toJson-interface. You can read more about [that here](https://github.com/speedment/speedment/wiki/Formatting-your-output-as-JSON).

### Upload
In this lab, we use `base64`-encoded strings to store images in the database. Since the encoding and decoding is done by the client, all we have to think about is making sure the user is authorised, and if so, add a row to the correct table.
```java
    ⋮
    @Override
    public String onUpload(String title, String description, 
        String imgData, String sessionKey) {
        // TODO: Write upload function.

        return getLoggedIn(sessionKey)
            .flatMap(me ->
                Image.builder()
                    .setTitle(title)
                    .setDescription(description)
                    .setImgData(imgData)
                    .setUploader(me.getId())
                    .setUploaded(LocalDateTime.now())
                    .persist()
            ).map(img -> "true")
             .orElse("false");
    }
    ⋮
```
The `getLoggedIn()`-method returns an `Optional<User>` that is present if the user is logged in and not otherwise. If a user is logged in, we create an `ImageBuilder`, fill in all the details and persist it to the database. Notice that we get the user id from the user object currently stored in the session map. If the user is not present or if the upload fail for some reason, the `Optional` will be unpresent at the end and `false` will be returned.

Transactions can fail if the database refuse the operation. A common example of this is that a constraint like an unique index or a foreign key prevent us from adding a row with that information. In the onUpload example above, the operation should never fail as long as the logged in user has not been removed manually from the schema.

**Normalizing the data**
> This could be a good time to talk a bit about normalization. You might have noticed that we only store the id of each user in the HashMap and not the entity object itself. Why is that you might ask? Well, when you work directly with SQL queries, a good practise is to keep the amount of queries to the database low since latency is one of the primary perfarmance bandits in most database applications. A common pattern is therefore to cache entities retreived somewhere in the application. But, since Speedment is already caching all entities in memory, an additional cache is meaningless. It is also difficult to keep the cache updated as persisted entities might change adress if they are changed, which will eventuelly happend when we implement the `update` command. We are therefore better off with a normalized structure where we only store the primary key of the entity and then look up the actual object whenever we have need for it. Speedment will change this to an `O(1)` complexity operation in the background.

### Find
The `find`-command is one of the most interesting tasks to implement. The purpose is to locate interesting users on the network based on a free text search. The users found should also be encoded to a JSON string. The method takes a `sessionKey` as the search result might be customized depending who is asking the question.

We will do this in three steps. First off, we write a solution that returns all users and format them correctly, without any filtering. This will be an acceptable solution, even though it is not very good.
```java
    ⋮
    @Override
    public String onFind(String freeText, String sessionKey) {
        // TODO: Write find function.

        return getLoggedIn(sessionKey)
            .map(me ->
                "{\"users\":[" +
                User.stream()
                    .map(User::toJson)
                    .collect(joining(", ")) +
                "]}"
            ).orElse("{\"users:\":[]}");
    }
    ⋮
```
We do a basic stream of all users, separate them with commas (",") to create a string an surround the result in the json structure. If the user is not logged in, the Optional will be empty from the beginning and an empty json array will be returned. Now we can start with the actual logic. First of, we only want to see users that match the inputted text in some way. To do this, we create a custom predicate that check if any field starts with the inputted text.
```java
    ⋮
    User.stream()
        // If the freetext matches any field.
        .filter(
            UserField.FIRSTNAME.startsWith(freeText).or(
            UserField.LASTNAME.startsWith(freeText)).or(
            UserField.MAIL.startsWith(freeText))
        )

        .map(User::toJson)
        .collect(joining(", ")) +
    "]}"
    ⋮
```
Here we can see one of the great feaatures of the Java 8 predicate interface. Using the "or" concatenator, we can create nested predicates with many complex criteria to express our query. The solution above should work now if you want to try it out. There are still plenty of room for improvement though.

One irritating thing you will notice is that we show up in the list. Following yourself is unnesscessary as you will always see you own pictures so this needs to be filtered out.
```java
    ⋮
    User.stream()
        // If the freetext matches any field.
        .filter(
            UserField.FIRSTNAME.startsWith(freeText).or(
            UserField.LASTNAME.startsWith(freeText)).or(
            UserField.MAIL.startsWith(freeText))
        )

        // And this is not us.
        .filter(UserField.ID.notEqual(me.getId()))

        .map(User::toJson)
        .collect(joining(", ")) +
    "]}"
    ⋮
```
Another irritating result is that people we are already following will show up in the list. This might not happend yet as we have not implemented the follow-command yet. We will go ahead anyway and filter out any existing followees.
```java
    ⋮
    User.stream()
        // If the freetext matches any field.
        .filter(
            UserField.FIRSTNAME.startsWith(freeText).or(
            UserField.LASTNAME.startsWith(freeText)).or(
            UserField.MAIL.startsWith(freeText))
        )

        // And this is not us.
        .filter(UserField.ID.notEqual(me.getId()))

        // Remove people we already follow
        .filter(them -> !me.linksByFollower()
            .anyMatch(LinkField.FOLLOWS.equal(them.getId()))
        )

        .map(User::toJson)
        .collect(joining(", ")) +
    "]}"
    ⋮
```
And finally, to spice things up a bit, we will order the results based on how many mutual followships we have.
```java
        ⋮
        // Remove people we already follow
        .filter(them -> !me.linksByFollower()
            .anyMatch(LinkField.FOLLOWS.equal(them.getId()))
        )

        // Sort the list after number of mutual contacts
        .limit(10).sorted((a, b) -> {
                final Set<Long> 
                        total = a.linksByFollower()
                                .map(Link::findFollows)
                                .map(User::getId)
                                .collect(Collectors.toSet()),

                        onlyB = b.linksByFollower()
                                .map(Link::findFollows)
                                .map(User::getId)
                                .collect(Collectors.toSet()),

                        intersection = new HashSet<>(total);

                intersection.retainAll(onlyB);
                total.addAll(onlyB);

                return total.size() - intersection.size();
        })

        .map(User::toJson)
        .collect(joining(", ")) +
    "]}"
    ⋮
```
We also limit the amount of results to 10 so that we do not need to sort the entire table.

We should also remove all passwords from the result before sending them to the client.
```java
        ⋮
        .map(u -> Json.allFrom(UserManager.get())
            .remove(UserField.PASSWORD)
            .build(u)
        )
        .collect(joining(", ")) +
    "]}"
    ⋮
```

### Follow
To follow another user, we simply create and persist a `Link` entity in the database. This is very similair to the `onUpload` command.
```java
    ⋮
    @Override
    public String onFollow(long userId, String sessionKey) {
        // TODO: Write follow function.

        return getLoggedIn(sessionKey)
            .flatMap(me -> Link.builder()
                .setFollower(me.getId())
                .setFollows(userId)
                .persist()
                .map(l -> "true")
            ).orElse("false");
    }
    ⋮
```
### Browse
This command is called every 10th second for every client to poll the server for new images. The command has two optional parameters for limiting the amount of pictures to load to a certain timespan. 
```java
    ⋮
    @Override
    public String onBrowse(String sessionKey, 
        Optional<Timestamp> from, Optional<Timestamp> to) {
        // TODO: Write browse function.

        return getLoggedIn(sessionKey).map(me -> 
            "{\"images\":[" + 
            
            // Stream us and all the people we follow
            Stream.concat(
                Stream.of(me),
                me.linksByFollower().map(Link::findFollows))
                
                // Get all the images uploaded by these users.
                .flatMap(User::images)
                
                // Filter the pictures uploaded since the last poll
                .filter(img -> !from.isPresent() 
                    || img.getUploaded().after(from.get()))
                .filter(img -> !to.isPresent()
                    || img.getUploaded().before(to.get()))
                
                // Convert them to json.
                .map(img -> img.toJson(new Json<Image>()
                    .put(ImageField.ID)
                    .put(ImageField.TITLE)
                    .put(ImageField.DESCRIPTION)
                    .put(ImageField.IMGDATA)
                    .put(ImageField.UPLOADED)
                    .put(ImageField.UPLOADER, new Json<User>()
                        .put(UserField.ID)
                        .put(UserField.MAIL)
                        .put(UserField.FIRSTNAME)
                        .put(UserField.LASTNAME)
                        .put(UserField.AVATAR)
                    )
                ))

                .collect(joining(", ")) + 
            "]}"
        ).orElse("false");
    }
    ⋮
```
The images shown should be custom to the user currently logged in. We solve this similar to how we did in the `onFind`-command.

**Traversing the graph**
> The `User::images` is a really useful method that is generated for each entity class that either has foreign keys to other tables or is referenced by another table. The method returns a concatenated stream of all the references between two tables, indepandent of the direction. In this case, this will be the same as calling `User::imagesByUploader`, but if you look at the `Link` references you can see that `User` has three methods; `User::links`, `User::linksByFollower`, `User::linksByFollows`. One method for each direction in the graph and one to get all connections, independant of the direction.

### Update
The last operation in the tutorial is the update command. It allows the user to edit his or her profile by changing name, email or profile avatar. This is a little bit different from earlier operations as updating an existing entity is done with the `update()` method. It returns an `Optional<User>`, and here is the tricky part, _this is a completly new java object_! From the moment the update method is called, the old entity should be discarded and allowed to garbage collect. Holding references to it will only waste space in the memory.
```java
    ⋮
    @Override
    public String onUpdate(String mail, String firstname, 
        String lastName, Optional<String> avatar, 
        String sessionKey) {
        // TODO: Write browse function.

	   return getLoggedIn(sessionKey)
            .flatMap(me -> {
                final UserBuilder ub = me.toBuilder()
                    .setMail(mail)
                    .setFirstName(firstname)
                    .setLastName(lastName);
                
                avatar.ifPresent(a -> ub.setAvatar(a));
                    
                return ub.update();
            }).map(u -> Json.allFrom(UserManager.get())
                .remove(UserField.PASSWORD)
                .build(u)
            )
            .orElse("false");
    }
    ⋮
```
An interesting method used in the example above is `toBuilder()`. It is used to create a builder clone of a particular entity that can be changed without affecting the old one.

## Conclusion
This was all for this tutorial! The server should run without any more modifications. If you want to continue on this example, a good next step might be to implement a more advanced find operation or to change the ordering of the pictures based on some other parameter than time. You can also check out the client code and modify it to do other things.

Have fun with Speedment!