# Tutorial: Hello Speedment
In this tutorial we will write a small application that asks for the users name and age and persist it in a mysql database. First of, we will initalise the database.

## Step 1: Setup the database
```sql
CREATE DATABASE HelloSpeedment DEFAULT CHARACTER SET utf8;
```

We will also add a table for storing the information.
```sql
CREATE TABLE IF NOT EXISTS `user` (
    `id` bigint(20) NOT NULL AUTO_INCREMENT,
    `name` varchar(32) NOT NULL,
    `age` int(5) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1;
```

## Step 2: Create a new Maven project
In your favorite IDE, create a new Maven project and add the following to your `pom.xml`-file:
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

Two new Maven targets will be available, `speedment:generate` and `speedment:gui`. `generate` is used to generate code from an existing `.groovy` project file and `gui` is used to connect to a database and create a groovy-file from that. We will use the `gui` command.

![Maven targets](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/netbeans_maven_targets.png)

The first time the GUI launches, you will be able to fill out your email adress to join our java-community.

![Enter your email adress](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/join_the_community.png)

Connect to your database. The Open Source version supports open source database managers. Remember to fill out the name of the database schema at the bottom!

![Enter your database credentials](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/connect_to_database.png)

Inside the GUI, you can either change the configuration using the controls or just go ahead and press **Generate code**!

![Press the generate button](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/generate_code.png)

Done! Speedment has generated models for every table in the database! You can now switch back to your IDE and start coding or you can go back to the GUI to further configure the generation.

![Back to your IDE](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/done.png)

## Step 3: Write the application
// TODO