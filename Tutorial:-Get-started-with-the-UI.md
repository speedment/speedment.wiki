Speedment uses json configuration files to generate java code from your database. The json files can either be created manually or by using the Speedment UI.

## Step 1 - Add Speedment to your pom.xml
To use Speedment in a Maven project, simply copy and paste the following lines (between the ... marker  lines) into your pom.xml-file.

```xml
...
<build>
    <plugins>
        ...
        <plugin>
            <groupId>com.speedment</groupId>
            <artifactId>speedment-maven-plugin</artifactId>
            <version>3.0.22</version>
        </plugin>

        ...
    </plugins>
</build>
<dependencies>
    ...
    <dependency>
        <groupId>com.speedment</groupId>
        <artifactId>runtime</artifactId>
        <version>3.0.22</version>
        <type>pom</type>
    </dependency>
    <dependency>
        <groupId>mysql</groupId>
        <artifactId>mysql-connector-java</artifactId>
        <version>5.1.44</version>
    </dependency>
    ...
</dependencies>
```

Make sure that you use the latest Speedment version available. The above example assumes using a MySQL database. If you compile the project, you will have two new Maven goals. To launch the UI, simply call `mvn speedment:tool` or run it from your IDE as illustrated in the picture below.


![Maven targets](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/idea_maven_targets.png)


## Step 2 - Join the community

![Enter your email adress](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/join_the_community.png)

The first time the UI launches, you will be able to fill out your email address to join our java-community.


## Step 3 - Connect to your database

<img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/select_database.png" width="500">

Connect to your database. The Open Source version supports open source database managers. Remember to fill out the name of the database schema at the bottom!


## Step 4 - Generate java-code

<img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/tool_gui_ready_to_generate.png" width="500">

Inside the UI, you can either change the configuration using the controls or just go ahead and press **Generate code**!


## Step 5 - Done!

![Back to your IDE](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/idea_done.png)

Done! Speedment has generated models for every table in the database! You can now switch back to your IDE and start coding or you can go back to the GUI to further configure the generation.


## What's Next?

Now when you have a project up and running, you can start with some of [the basic API examples](https://github.com/speedment/speedment/wiki/Speedment-API-Quick-Start), or, you can [do the Hello Speedment tutorial](https://github.com/speedment/speedment/wiki/Tutorial:-Hello-Speedment)!