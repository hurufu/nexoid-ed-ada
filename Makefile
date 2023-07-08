.PHONY: prove index clean run

run: obj/demo
	./$<
prove: obj/gnatprove/gnatprove.out
	cat $<
clean: R := obj tags
clean:
	$(let f,$(strip $(wildcard $R)),$(if $f,$(RM) -r -- $f,))
index: tags

obj/demo: main.gpr spark.adc demo.adb nexoid-types.ads
	gprbuild -P $< -s
obj/gnatprove/gnatprove.out: main.gpr spark.adc
	gnatprove -P $< --mode=gold --level=4
tags: $(wildcard *.ads *.adb)
	ctags -f $@ -R ..
