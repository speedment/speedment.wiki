This guide describes how to install Speedment by using our [Initializer](https://www.speedment.com/initializer) which makes it super simple to set up a new Speedment project with [Maven](https://maven.apache.org). Please note that your project needs to be using Java 8 or above.

## Tested IDEs
Although these instructions might also work on other variants, we have only tested these instructions on the following IDEs:

* Netbeans 8.2 
* IDEA 2018.1 Community Edition
* Eclipse Oxygen

## Using Speedment with a Maven Project

Head over to our [Initializer](https://www.speedment.com/initializer) to generate a customized `pom.xml` for your project by filling in your project details. 

<a href="https://www.speedment.com/initializer"><img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/initializer.png" width=600>

_The Initializer is found on [www.speedment.com/initializer](https://www.speedment.com/initializer)._ 

Once you have generated your `pom.xml`, create a new Maven project in your IDE and paste the code to your project's `pom.xml`-file.

Two new Maven targets will be available, `speedment:generate` and `speedment:tool`. `generate` is used to generate code from an existing `.json` project file and `tool` is used to connect to a database and create a JSON-file from that. 

![Maven targets](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/gui/idea_maven_targets.png)

# What's next? 
Now it's time to connect to your database. We'll show you how that's done in our next guide: [Connect to Your Database](https://github.com/speedment/speedment/wiki/Connect-to-Your-Database). 