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
