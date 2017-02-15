Assuming you have a relational database, this tutorial describes how to set up your IDE to access the data via Speedment. Depending on your choice of IDE, please refer to the corresponding section. For an even quicker project setup, please refer to the [Quick Start](https://github.com/speedment/speedment#quick-start) which shows you how to set up a Speedment powered Java project by copy-pasting and run a single line to your command line.

[IntelliJ IDEA](#intellij-idea)

[Netbeans IDE](#netbeans-ide)

[Eclipse](#eclipse)

Following the specific instructions for your IDE you will start the Speedment UI for your new project. You are then set to start exploring the power of Speedment. The recommended next step is the [step 2 of the Get started with the UI tutorial](https://github.com/speedment/speedment/wiki/Tutorial:-Get-started-with-the-UI#step-2---join-the-community). (Step one of that tutorial is a less verbose version of the page you have just read.)

## IntelliJ IDEA

This guide explains the steps of creating a new Speedment project in IntelliJ IDEA.

1. Go to **File → New → Project...**

2. Make sure you are under the **Maven** tab, make sure that the **Project SDK** is 1.8 and that the **Create from archetype**-checkbox is unchecked. Click the Next button.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/idea/intellij1.png" width=600>

3. Enter a **GroupId**, **ArtifactId** and **Version** for the new project. Any values can be used.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/idea/intellij2.png" width=600>

  When you have entered the properties, click **Next**.

4. Enter a **Project name** and **Project location**. Any values can be used. Click **Finish**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/idea/intellij3.png" width=600>

5. You will now return to the workspace of IntelliJ IDEA. Expand the newly created project by clicking the arrow on the left side of the project name.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/idea/intellij4.png" width=300>

6. Double-click the file named "**pom.xml**" and copy-paste the following to the contents of that file. 

  ```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.company</groupId>
    <artifactId>speedment-test</artifactId>
    <version>1.0.0-SNAPSHOT</version>

    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>mysql</db.groupId>
        <db.artifactId>mysql-connector-java</db.artifactId>
        <db.version>5.1.39</db.version>
    </properties>

    <build>
        <plugins>
            <plugin>
                <groupId>com.speedment</groupId>
                <artifactId>speedment-maven-plugin</artifactId>
                <version>${speedment.version}</version>
                <dependencies>
                    <dependency>
                        <groupId>${db.groupId}</groupId>
                        <artifactId>${db.artifactId}</artifactId>
                        <version>${db.version}</version>
                    </dependency>
                </dependencies>
            </plugin>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <configuration>
                    <source>1.8</source>
                    <target>1.8</target>
                </configuration>
            </plugin>
        </plugins>
    </build>
    <dependencies>
        <dependency>
            <groupId>com.speedment</groupId>
            <artifactId>runtime</artifactId>
            <version>${speedment.version}</version>
            <type>pom</type>
        </dependency>
        <dependency>
            <groupId>${db.groupId}</groupId>
            <artifactId>${db.artifactId}</artifactId>
            <version>${db.version}</version>
        </dependency>
    </dependencies>
</project>
```

  As perhaps evident from the **`<properties>`** this assumes a mysql database. Please replace the **`<properties>`** to refer to another database if needed as follows.

  PostgreSQL

  ```xml
    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>org.postgresql</db.groupId>
        <db.artifactId>postgresql</db.artifactId>
        <db.version>9.4-1206-jdbc4</db.version>
    </properties>
```

 MariaDB

  ```xml
    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>org.mariadb.jdbc</db.groupId>
        <db.artifactId>mariadb-java-client</db.artifactId>
        <db.version>1.5.7</db.version>
    </properties>
```

7. Reimport the edited pom.xml file in case Idea is not configured to do so automatically.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/idea/intellij7.png" width=600>

8. Run the **speedment:tool** maven goal to start up the Speedment UI tool. 

<img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/idea/intellij8.png" width=600>

***

## Netbeans IDE

This guide explains the steps of creating a new Speedment project in NetBeans IDE.

1. The first step of creating a new Ext Speeder project in Netbeans is to press the **New Project...** button in the toolbar.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/netbeans/netbeans1.png" width=300>

2. This will open a guide for creating a new project. Speedment is made for the **Maven** build tool, so go to the Maven category and select **Java Application**. Press **Next**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/netbeans/netbeans2.png" width=600>

3. Select a **Project Name** and perhaps set other properties for the new server application. Any values can be used. Press **Finish**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/netbeans/netbeans3.png" width=600>

4. The new project is created. Right click on the new project and select **Open POM**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/netbeans/netbeans4.png" width=200>

5. Replace the **pom.xml** file contents with the following.

  ```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.company</groupId>
    <artifactId>speedment-test</artifactId>
    <version>1.0.0-SNAPSHOT</version>

    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>mysql</db.groupId>
        <db.artifactId>mysql-connector-java</db.artifactId>
        <db.version>5.1.39</db.version>
    </properties>

    <build>
        <plugins>
            <plugin>
                <groupId>com.speedment</groupId>
                <artifactId>speedment-maven-plugin</artifactId>
                <version>${speedment.version}</version>
                <dependencies>
                    <dependency>
                        <groupId>${db.groupId}</groupId>
                        <artifactId>${db.artifactId}</artifactId>
                        <version>${db.version}</version>
                    </dependency>
                </dependencies>
            </plugin>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <configuration>
                    <source>1.8</source>
                    <target>1.8</target>
                </configuration>
            </plugin>
        </plugins>
    </build>
    <dependencies>
        <dependency>
            <groupId>com.speedment</groupId>
            <artifactId>runtime</artifactId>
            <version>${speedment.version}</version>
            <type>pom</type>
        </dependency>
        <dependency>
            <groupId>${db.groupId}</groupId>
            <artifactId>${db.artifactId}</artifactId>
            <version>${db.version}</version>
        </dependency>
    </dependencies>
</project>
```

  As perhaps evident from the **`<properties>`** this assumes a mysql database. Please replace the **`<properties>`** to refer to another database if needed as follows.

  PostgreSQL

  ```xml
    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>org.postgresql</db.groupId>
        <db.artifactId>postgresql</db.artifactId>
        <db.version>9.4-1206-jdbc4</db.version>
    </properties>
```

 MariaDB

  ```xml
    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>org.mariadb.jdbc</db.groupId>
        <db.artifactId>mariadb-java-client</db.artifactId>
        <db.version>1.4.0</db.version>
    </properties>
```

6. Select the new project in the **Projects tree**. Right-click on the project and select **Clean and Build…** Netbeans will now download all the Ext Speeder components.

7. A new goal named “speedment tool” will appear in the **Navigator** panel. 

  netbeans6
  Tip: If the Navigator component is not visible, it can opened from the menu bar by pressing **Window → Navigator** or by pressing **Ctrl+7** on the keyboard. If it is showing but does not contain anything, it means that the project root node is not selected in the Projects component.

8. Double click on **speedment tool** to launch the Speedment UI.

***

## Eclipse

This guide explains the steps of creating a new Ext Speeder project in Eclipse.

1. Open up a new Eclipse Workspace where the Ext Speeder project is to be located.

2. Go to the **Create Project** button in the toolbar, press the small arrow-down icon next to it and select **Other…**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/eclipse/eclipse1.png" width=200>

3. Select the **Maven Project** Wizard. Click **Next**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/eclipse/eclipse2.png" width=600>

4. Make sure that the checkbox “Create a simple project…” is checked. Click **Next**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/eclipse/eclipse3.png" width=600>

5. Fill in the data for your project. Any values can be used. Click **Finish**.

  <img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/eclipse/eclipse4.png" width=600>

6. The project is created. Expand the project and double-click the file named “pom.xml”. Select the tab “pom.xml” in the lower portion of the editor and add replace the contents of the “pom.xml” file with the following.

  ```xml
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.company</groupId>
    <artifactId>speedment-test</artifactId>
    <version>1.0.0-SNAPSHOT</version>

    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>mysql</db.groupId>
        <db.artifactId>mysql-connector-java</db.artifactId>
        <db.version>5.1.39</db.version>
    </properties>

    <build>
        <plugins>
            <plugin>
                <groupId>com.speedment</groupId>
                <artifactId>speedment-maven-plugin</artifactId>
                <version>${speedment.version}</version>
                <dependencies>
                    <dependency>
                        <groupId>${db.groupId}</groupId>
                        <artifactId>${db.artifactId}</artifactId>
                        <version>${db.version}</version>
                    </dependency>
                </dependencies>
            </plugin>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <configuration>
                    <source>1.8</source>
                    <target>1.8</target>
                </configuration>
            </plugin>
        </plugins>
    </build>
    <dependencies>
        <dependency>
            <groupId>com.speedment</groupId>
            <artifactId>runtime</artifactId>
            <version>${speedment.version}</version>
            <type>pom</type>
        </dependency>
        <dependency>
            <groupId>${db.groupId}</groupId>
            <artifactId>${db.artifactId}</artifactId>
            <version>${db.version}</version>
        </dependency>
    </dependencies>
</project>
```

  As perhaps evident from the **`<properties>`** this assumes a mysql database. Please replace the **`<properties>`** to refer to another database if needed as follows.

  PostgreSQL

  ```xml
    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>org.postgresql</db.groupId>
        <db.artifactId>postgresql</db.artifactId>
        <db.version>9.4-1206-jdbc4</db.version>
    </properties>
```

 MariaDB

  ```xml
    <properties>
        <speedment.version>3.0.1</speedment.version>
        <db.groupId>org.mariadb.jdbc</db.groupId>
        <db.artifactId>mariadb-java-client</db.artifactId>
        <db.version>1.4.0</db.version>
    </properties>
```

7. Speedment is designed to run as a Maven Goal inside the IDE, but Eclipse does not have a list of executable goals like other IDEs have. Instead, an action for running the tool must be created manually.

  * The first time the Speedment Tool is used, press the small arrow to the right of the **Run** icon in the Eclipse toolbar and select **Run As → Maven Build** or press **Alt+Shift+X, M** on the keyboard.

  * Enter a **Name:** for the goal that can be recognized to be the Speedment Tool, like “speedment-tool”.

  * Enter a **Base directory:** for the goal to run in. The easiest way of doing this is to press the **Browse Workspace…** button and select the root node there.

  * Enter “speedment:tool” as the **Goals:** to run.

  * Click **Apply** to save the action. To run the tool immediately, press **Run**.

  * To run the “speedment:tool”-goal again, simply press the arrow-down icon beside the **Run** button in the toolbar and select the new action. This will relaunch the Ext Speeder tool.