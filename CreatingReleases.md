_how to create a Salta release and publish it on Maven Central_

# Creating Releases
During development, the version is always set to the next version with the -SNAPSHOT suffix.

To build a release, first the `~/.m2/settings.xml` file has to be set up using the Sonatype Jira credentials:

	<?xml version="1.0" encoding="UTF-8"?>
	<settings>
		<servers>
			<server>
				<id>ossrh</id>
				<username>your-jira-id</username>
				<password>your-jira-pwd</password>
			</server>
		</servers>
	</settings>
	
Then a release can be perfomed with

	mvn  -DskipTests -Darguments=-DskipTests release:clean release:prepare
	
by answering the prompts for versions and tags, followed by
	
	mvn  -DskipTests -Darguments=-DskipTests release:perform

Finally, put the release to the central repository by

	...
	cd target/checkout
	mvn nexus-staging:release -P release

Last but not least, do not forget to bump the versions in the examples in this file.