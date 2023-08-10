.PHONY: prove index clean run

run: run-test
run-%: obj/%
	./$<
prove: prove-test
prove-%: main.gpr spark.adc
	gnatprove -P $< --mode=gold --level=4 $*
clean: R := obj tags nexoid-fast.adb nexoid-fast.ads
clean:
	$(let f,$(strip $(wildcard $R)),$(if $f,$(RM) -r -- $f,))
index: tags

obj/%: main.gpr nexoid-fast.adb nexoid-fast.ads
	gprbuild -P $< -s $*
%.mk: main.gpr %.adb
	echo "obj/$*: $$(gnatinspect -P main.gpr --command='depends $*.adb' | tr '\n' ' ')" >$@
tags: $(wildcard *.ads *.adb)
	ctags -f $@ -R .
%.ads %.adb: %.drn
	drakon-gen -in $(shell realpath $<)
