This tutorial describes how to install Speedment by using our [Initializer](www.speedment.com/initializer) which makes it super simple to set up a new Speedment project with [Maven](https://maven.apache.org). Fill in your project details and see the configuration change in real time. 

<a href="https://www.speedment.com/initializer"><img src="https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/ide/initializer.png" width=600>

_The Initializer is found on [www.speedment.com/initializer](www.speedment.com/initializer)._ 

Once you have generated your xml-file. Create a file somewhere on your computer called pom.xml and insert the generated code. 

To compile the Maven project, run the following command in your terminal in the same directory as your pom-file:

`mvn clean install`

This will generate two new Maven goals on your computer. 

Now it's time to connect to your database. We'll show you how that's done in our next guide: [Connecting to Your Database](https://github.com/speedment/speedment/wiki/Tutorial:-Get-started-with-the-UI). 