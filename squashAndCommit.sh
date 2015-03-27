#!/bin/sh

message=`git log --format=%B origin..HEAD | sort| uniq| grep -v '^$'`
git reset --soft origin
git commit -m "$message"
