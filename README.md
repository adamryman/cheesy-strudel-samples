# cheesy strudel samples

My collection of strudel samples.

To use, add this to the top of your strudel recipe.

```
samples('github:adamryman/cheesy-strudel-samples')
```

Then access the samples like any "bank"

```
$: n("0").s("directory_sample_was_added")
```

## build strudel.json

`strudel.json` is used by strudel to map filesystem to sample banks.

Whenever any sample is added or moved, we need to make the strudel-file again.

```
make strudel-file
```

## Run locally

```
# add wav file somewhere like ./experiments/foobar
make strudel-file
make sample-server
```

Then in local strudel add

```
samples('http://localhost:5432/')
$: n("0").s("foobar")
```

And when you hit play you should hear something.


## Docs for samples

https://strudel.cc/learn/samples/
