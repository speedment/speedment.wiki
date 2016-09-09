Speedment use Groovy configuration files to generate java code from your database. The groovy files can either be created manually or by using the Speedment UI.

## Step 1 - Add Speedment to your pom.xml
To use Speedment in a Maven project, simply copy and paste the following lines (between the ... marker  lines) into your pom.xml-file.

```xml
<build>
    <plugins>
        ...
        <plugin>
            <groupId>com.speedment</groupId>
            <artifactId>speedment-maven-plugin</artifactId>
            <version>${speedment.version}</version>
        </plugin>
        ...
    </plugins>
</build>
<dependencies>
    ...
    <dependency>
        <groupId>com.speedment</groupId>
        <artifactId>speedment</artifactId>
        <version>${speedment.version}</version>
    </dependency>
    ...
</dependencies>
```

Make sure that you use the latest ${speedment.version} available. If you compile the project, you will  have two new Maven goals to play with! To launch the UI, simply call `mvn speedment:tool` or run it from your IDE as illustrated in the picture below.


![Maven targets](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/idea_maven_targets.png)


## Step 2 - Join the community

![Enter your email adress](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/join_the_community.png)

The first time the UI launches, you will be able to fill out your email address to join our java-community.


## Step 3 - Connect to your database

![Enter your database credentials](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/connect_to_database.png)

Connect to your database. The Open Source version supports open source database managers. Remember to fill out the name of the database schema at the bottom!


## Step 4 - Generate java-code

![Press the generate button](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/tool_gui_ready_to_generate.png)

Inside the UI, you can either change the configuration using the controls or just go ahead and press **Generate code**!


## Step 5 - Done!

![Back to your IDE](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/idea_done.png)

Done! Speedment has generated models for every table in the database! You can now switch back to your IDE and start coding or you can go back to the GUI to further configure the generation.


## What's Next?

Now when you have a project up and running, you can start with some of [the basic API examples](https://github.com/speedment/speedment/wiki/Speedment-API-Quick-Start), or, you can [do the Hello Speedment tutorial](https://github.com/speedment/speedment/wiki/Tutorial:-Hello-Speedment)!