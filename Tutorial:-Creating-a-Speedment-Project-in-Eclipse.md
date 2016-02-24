In this tutorial we will use an Archetype to get a new Speedment Maven Project up and running on the Eclipse IDE. We will be using Eclipse Mars (with Maven support) for this guide, but the steps should be similar in earlier versions of the development tool as well.

# Step 1: Creating the Project
![Eclipse Blank Startscreen](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/startscreen.png)

Open up a new Eclipse Workspace where you want to put your Speedment project.

![Opening the Create New Project wizard](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/new_project_other.png)

Go to the "Create Project" button in the toolbar, press the small arrow-down icon next to it and select "Other". You can also press "Ctrl+N" on your keyboard.

![New Maven Project Dialog](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/new_maven_project.png)

In the Wizard, find the "Maven" folder and select "Maven Project". If you are missing this folder, you are missing the Maven plugin for Eclipse and will need to go back and install that. Press "Next >".

![Create from archetype](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/from_archetype.png)

Make sure that the "Create a simple project" option is unchecked before proceeding. If it is checked, you will not be able to specify the template to use for your application and will have to add the speedment dependency and maven plugin manually. Press "Next >".

![Add the Speedment archetype to local catalog](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/add_archetype.png)

The first time you use the Speedment archetype you might have to add it to your local catalog. To do this, press the "Add Archetype..." button.

![The speedment archetype basic](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/speedment_archetype_basic.png)

In the dialog that opens, enter the following details:

| Property                | Value                           |
| ----------------------- | ------------------------------- |
| Archetype Group Id:     | com.speedment                   |
| Archetype Artifact Id:  | speedment-archetype-basic       |
| Archetype Version:      | (Latest Version)                |
| Repository URL:         | https://repo1.maven.org/maven2  |

You can find the latest version released [at the Maven Central Repository site](http://search.maven.org/#search%7Cgav%7C1%7Cg%3A%22com.speedment%22%20AND%20a%3A%22speedment-archetype-basic%22).

When you have filled in the details, press "Ok".

![The speedment archetype has been added](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/speedment_archetype_added.png)

It might take a while for the Speedment Archetype to appear if the Maven Central Repository has not yet been indexed. You should find the speedment-archetype-basic in the list if you use the filter. If not, try and restart Eclipse to let it update its indexes.

Select "speedment-archetype-basic" and press "Next >".

![Archetype Properties](https://github.com/speedment/speedment-resources/blob/master/src/main/resources/wiki/eclipse/archetype_properties.png)

Enter a Group Id and an Artifact id for you own app. In this example we named it "awesome-app" and used "com.company" as a group id. When you have done this, press "Finish".

![Project has been created](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/project_created.png)

The new speedment project has now been created!

# Step 2: Running the Speedment GUI Maven Goal
To start generating code from your database you will need to launch the Speedment UI. The process of doing this is a bit different in Eclipse than in NetBeans or IntelliJ. Since there are no list in the IDE over available maven goals, we will need to run the gui goal manually.

![Running the Maven Goal for the first time](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/running_the_maven_goal_for_the_first_time.png)

When running the Speedment GUI Maven Goal for the first time, press the small arrow to the right of the "Run" icon in the toolbar and select "Run As" -> "3 Maven Build" or press "Alt+Shift+X, M" on the keyboard.

![Configuring the Maven Goal](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/configuring_maven_goal.png)

Enter a "Name:" for the goal that you will recognize to be the Speedment GUI, in this case "awesome-app-gui". Enter a "Base directory:" for the goal to run in. The easiest way of doing this is to press the "Browse Workspace..." button and select the root node there. The third thing you need to change is to enter "speedment:gui" as the "Goals:" to run. 

When you have done this, press "Apply" to save your settings and then you can press "Run" to launch the Speedment user interface.

![Running the goal again](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/run_the_goal_again.png)

When you want to run the speedment:gui-goal again, you can simply press the arrow-down icon beside the "Run" button in the toolbar and select the goal you just created. This will relaunch the UI.

# Step 3: Proceed in the User Interface
![Connect to the database using the user interface](https://raw.githubusercontent.com/speedment/speedment-resources/master/src/main/resources/wiki/eclipse/ui_connect_to_db.png)

When the User Interface launches, simply follow the steps explained [in this separate tutorial](https://github.com/speedment/speedment/wiki/Tutorial:-Get-started-with-the-UI) to begin generating your custom database code!

Good luck!