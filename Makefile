.PHONY: prove index clean run

run: run-functional
run-%: obj/%
	./$<
prove: obj/gnatprove/gnatprove.out
	cat $<
clean: R := obj tags
clean:
	$(let f,$(strip $(wildcard $R)),$(if $f,$(RM) -r -- $f,))
index: tags

obj/demo: main.gpr spark.adc demo.adb nexoid-types.ads nexoid.ads
	gprbuild -P $< -s
obj/functional: main.gpr spark.adc functional.adb nexoid-alt.ads nexoid.ads nexoid-alt.adb nexoid-common.ads
	gprbuild -P $< -s
obj/gnatprove/gnatprove.out: main.gpr spark.adc
	gnatprove -P $< --mode=gold --level=4
tags: $(wildcard *.ads *.adb)
	ctags -f $@ -R ..
