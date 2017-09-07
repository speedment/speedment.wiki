#!/bin/bash

VERSIONS_FILE=./versions.sh

if [[ `git remote -v | grep speedment.wiki.git | wc -l` -eq 0 ]]; then
	echo "The current directory does not seem to be a speedment.wiki git repo"
	exit 10
fi

if [[ `git status | grep "working tree clean" | wc -l` -eq 0 ]]; then
	echo "There are changes to the current directory that need to be committed/reverted before we can continue:"
	git status
	exit 10
fi

echo "Making sure we have the latest changes"
git pull

nano ${VERSIONS_FILE}
git add ${VERSIONS_FILE}
git commit -m "Update versions repository to new versions"

source ${VERSIONS_FILE}

function update_wiki {
	GROUP_ID=$1
	ARTIFACT_ID=$2
	VERSION=$3

	echo "---"
	echo "Updating ${GROUP_ID}.${ARTIFACT_ID} to version ${VERSION}"
	echo "---"

	perl -0777 -i -pe "s:(<groupId>${GROUP_ID}</groupId>[\n\s]*<artifactId>${ARTIFACT_ID}</artifactId>[\n\s]*)<version>(\d*.\d*.\d*)</version>:\$1<version>${VERSION}</version>:g" *.md
	git --no-pager diff
	git add -A
	git commit -m "Bump ${GROUP_ID}.${ARTIFACT_ID} to version ${VERSION}"
}

update_wiki com.speedment speedment-maven-plugin ${SPEEDMENT_VERSION}
update_wiki com.speedment runtime ${SPEEDMENT_VERSION}
update_wiki com.speedment.plugins json-stream ${SPEEDMENT_VERSION}
update_wiki mysql mysql-connector-java ${MYSQL_CONNECTOR_VERSION}
update_wiki org.postgresql postgresql ${POSTGRES_CONNECTOR_VERSION}
update_wiki org.mariadb.jdbc mariadb-java-client ${MARIA_DB_CONNECTOR_VERSION}

echo "Please review the committed changes and consider pushing upstream."
