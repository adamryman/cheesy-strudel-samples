
# Update strudel.json file
strudel-file:
	rm strudel.json || true
	# Add timeout because I cannot figure out how to run the sampler without it
	# launching into the server
	timeout 1s npx --yes @strudel/sampler --json || true
	# Just in case the first failed to run.
	(test -f strudel.json || (echo 'strudel file not found, running 2s' && timeout 2s npx --yes @strudel/sampler --json)) || true
	(test -f strudel.json || (echo 'strudel file not found, running 5s' && timeout 5s npx --yes @strudel/sampler --json)) || true
	cat strudel.json | jq -c 'del(._source)' | jq -c '.["_base"] = "https://raw.githubusercontent.com/adamryman/cheesy-strudel-samples/main/"' > tmp.json
	mv tmp.json strudel.json
	cat strudel.json

# Access samples in strudel via
# samples('http://localhost:5432/')
sample-server:
	npx @strudel/sampler
