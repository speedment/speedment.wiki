In this tutorial we will use Speedment to log exceptions in a single-table database. First off, we need to create the schema.

```sql
CREATE DATABASE IF NOT EXISTS `errors` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;

USE `errors`;
```

We then need to create the table to store our errors in.
```sql
CREATE TABLE IF NOT EXISTS `error` (

    `id` bigint(20) NOT NULL 
        AUTO_INCREMENT,

    `timestamp` timestamp NOT NULL 
        DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    `message` text NOT NULL,
  
    PRIMARY KEY (`id`)

) ENGINE=InnoDB DEFAULT CHARSET=utf8 AUTO_INCREMENT=1 ;
```

Since every client must have access to the database to make changes there we will create a new MySQL user and only grant it writing rights to this single table.

```sql
CREATE USER 'logger'@'%' IDENTIFIED BY 'pass1234';

GRANT INSERT ON `errors`.`error` 
    TO  'logger'@'%'
    IDENTIFIED BY  'pass1234'
    WITH MAX_QUERIES_PER_HOUR 0 
    MAX_CONNECTIONS_PER_HOUR 0 
    MAX_UPDATES_PER_HOUR 0 
    MAX_USER_CONNECTIONS 0
;
```

And now we can start with the java part. Open up your favorite IDE and add the `Speedment` dependency and `Speedment Maven Plugin` to your `pom.xml`-file. A complete guide for how to do this [is available here](https://github.com/speedment/speedment/wiki/Tutorial:-Get-started-with-the-UI).

Go into your `src/main/groovy/` folder, creating it if it doesn't exist, and create a new file called `speedment.groovy`. Enter the following details into the file:

```groovy
import com.speedment.config.parameters.OrderType;
import com.speedment.internal.core.db.MySqlDbmsHandler;

name = "errors";
enabled = true;
packageName = "com.speedment.examples";
packageLocation = "src/main/java";

dbms {
    name = "db0";
    enabled = true;
    username = "root";
    password = "!!!ROOT PASSWORD HERE!!!";
    typeName = "MySQL";
    ipAddress = "127.0.0.1";
    port = 3306;

    schema {
        name = "errors";
        enabled = true;
        schemaName = "errors";
        defaultSchema = false;
        
        table {
            name = "error";
            tableName = "error";
            enabled = true;
            
            column {
                name = "id";
                enabled = true;
                nullable = false;
                mapping = java.lang.Long.class;
                autoincrement = true;
            }
            column {
                name = "timestamp";
                enabled = true;
                nullable = false;
                mapping = java.sql.Timestamp.class;
            }
            column {
                name = "message";
                enabled = true;
                nullable = false;
                mapping = java.lang.String.class;
            }
            primaryKeyColumn {
                name = "id";
                enabled = true;
            }
            index {
                name = "PRIMARY";
                enabled = true;
                unique = true;
                indexColumn {
                    name = "id";
                    orderType = OrderType.ASC;
                    enabled = true;
                }
            }
        }
    }
}
```

If your database is located somewhere else than on localhost, remember to change the info before you generate. When the file looks correct, click on the project node and run the `speedment generate` goal. Note that the groovy-file need access to the database structure when the code is generated, but you can set more limited credentials in your runtime-application.

![The maven goal for generating sources](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/errorlogger/generate_goal.png)

Three packages should be created. The location of these can be controlled in the `.groovy`-file.

![The three new packages](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/errorlogger/three_packages.png)

Now when all the database code has been generated it is easy to add logging to the application. To make sure the Speedment platform is started before any logging we can use the Singleton-pattern. Create a new java-singleton-class as follows:

```java
public final class ErrorLogger {

    private final ErrorsApplication speed;
    private final ErrorManager errors;

    private ErrorLogger() {
        speed = new ErrorsApplicationBuilder()
                .withUsername("logger")
                .withPassword("pass1234")
                .build();

        errors = speed.getOrThrow(ErrorManager.class);
    }

    public void log(Throwable thrw) {
        errors.newEmptyEntity()
                .setMessage(thrw.getMessage())
                .persist(errors);
    }

    public static ErrorLogger inst() {
        return Holder.INST;
    }

    private static class Holder {
        private static final ErrorLogger INST = new ErrorLogger();
    }
}
```

Now we can call the log method to persist the message in our database!

```java
try {
    int i = 10 / 0;
} catch (Exception ex) {
    ErrorLogger.inst().log(ex);
    System.exit(-1);
}
```