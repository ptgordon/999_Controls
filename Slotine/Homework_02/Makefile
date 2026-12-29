# Homework build. Run `make` to regenerate script output and build main.pdf.

DOC     := main
SCRIPTS := $(wildcard hw_*.m)
OUTPUTS := $(patsubst %.m,output/%.txt,$(SCRIPTS))
DRAWIOS := $(wildcard *.drawio)
FIGS    := $(patsubst %.drawio,figures/%.pdf,$(DRAWIOS))
# Scripts that draw something also get a PDF export of the figure. Detected by
# looking for a plotting call, so a new plotting script needs no edit here.
PLOTCALLS := plot|semilogx|semilogy|loglog|stem|stairs|bar|hist|surf|mesh|contour|quiver|step|impulse|bode|nyquist|rlocus|pzmap|zplane
LPAREN    := (
PLOTM     := $(shell grep -lE '^[^%#]*\b($(PLOTCALLS))[[:space:]]*\$(LPAREN)' $(SCRIPTS) /dev/null)
PLOTFIGS  := $(patsubst %.m,figures/%.pdf,$(PLOTM))
# Exported figure size, in inches. The PDF page is cropped to exactly this, so
# \includegraphics scales it to the text width with no stray margins.
FIGSIZE ?= 6.5 4
DRAWIO  := $(shell command -v drawio 2>/dev/null)
# Any PDF viewer that reloads when the file changes (zathura does).
VIEWER  ?= zathura
# Where `make watch` parks the build chatter, so it can share a terminal with
# an editor without painting over it. Covered by *.log in .gitignore.
BUILDLOG ?= build.log
# Each poll builds into this, and it replaces $(BUILDLOG) only when the build
# actually did something. A no-op poll leaves the previous log alone, so the
# output of a failed build survives until the next real build.
BUILDTMP  := $(BUILDLOG).tmp
# PID of the loop inside `make watch`, so `make stop` can find it. Signalling
# make itself is unreliable -- it blocks SIGINT/SIGTERM while a recipe runs --
# so the pidfile records the loop's shell, whose death make does notice.
WATCHPID ?= .watch.pid
# Scripts run in MATLAB, not Octave: Octave's invfreqs() normalizes the fit
# differently and gives different models. Needs R2025a or newer (theme()) with
# the Signal Processing and Control System Toolboxes. Point at another install
# with e.g. MATLAB="/path/to/matlab -batch".
MATLAB ?= matlab -batch
# Headless, MATLAB warns on every print that it has no graphics hardware.
# Silence that one so it does not land in the captured output.
MLSETUP := warning('off','MATLAB:graphics:HardwareUnavailable'); set(0,'DefaultFigureVisible','off');

.PHONY: all figures clean distclean watch stop view

# The no-op recipe keeps `make watch` quiet when nothing is stale.
all: $(DOC).pdf
	@:

# Hand-made figures (draw.io exports, scans, screenshots) are prerequisites
# too, so editing one rebuilds the PDF -- \answerfigure takes any format
# graphicx reads, not just the generated PDFs. figures/hw_*.pdf are always script
# exports, never hand-made: one left behind after its script stops plotting
# would otherwise match the export rule below and re-run a script that has no
# figure to print.
HANDFIGS := $(filter-out $(PLOTFIGS) figures/hw_%.pdf,$(wildcard figures/*.pdf figures/*.png figures/*.jpg figures/*.jpeg))

$(DOC).pdf: $(DOC).tex $(SCRIPTS) $(OUTPUTS) $(PLOTFIGS) $(HANDFIGS)
# -g: force a real run. latexmk cannot see figures reached via \IfFileExists,
# so let make decide staleness (prereqs above) and force latexmk when it does.
	latexmk -pdf -g -silent -interaction=nonstopmode $(DOC).tex

# Console output for each script, captured verbatim.
# Figures are forced invisible so a build never pops a plot window open.
output/%.txt: %.m
	@mkdir -p output
	$(MATLAB) "$(MLSETUP) run('$<');" > $@ 2>&1

# Diagrams. Needs the draw.io desktop app on PATH; otherwise export by hand:
#   draw.io > File > Export as > PDF (crop to page), save into figures/.
figures: $(FIGS) $(PLOTFIGS)

# Figure drawn by a script: run it headless, then print whatever figure it left
# open. Scripts keep plain `figure; plot(...)` -- the export lives here.
# A script that opens several figures also gets one PDF per figure, named by
# figure number: figure(3) in hw_09_1A.m -> figures/hw_09_1A-fig3.pdf.
# Figures are forced to the light theme: MATLAB otherwise follows the desktop
# theme and can export dark plots onto the white page.
figures/hw_%.pdf: hw_%.m
	@mkdir -p figures
	$(MATLAB) "$(MLSETUP) run('$<'); figs = findall(groot,'type','figure'); [~,i] = sort([figs.Number]); figs = figs(i); for f = figs(:)', theme(f,'light'); set(f,'PaperUnits','inches','PaperSize',[$(FIGSIZE)],'PaperPosition',[0 0 $(FIGSIZE)]); if numel(figs) > 1, print(f,'-dpdf',sprintf('figures/hw_$*-fig%d.pdf',f.Number)); end; end; print(gcf,'-dpdf','$@');"

# Diagram drawn in TikZ: figures/<name>.tex is a standalone document whose page
# the standalone class crops to the drawing itself. Labels stay editable text,
# so renaming a spring is a one-line change plus a rebuild.
figures/%.pdf: figures/%.tex
	latexmk -pdf -g -silent -interaction=nonstopmode -output-directory=figures $<

figures/%.pdf: %.drawio
	@mkdir -p figures
ifeq ($(DRAWIO),)
	@echo "drawio CLI not found -- export $< to $@ manually (File > Export as > PDF)"; false
else
	$(DRAWIO) --export --crop --format pdf --output $@ $<
endif

# Rebuild on every save. Polls once a second and lets make decide whether
# anything is actually stale, so an idle loop costs nothing. Ctrl-C to stop.
# Unlike `latexmk -pvc` this also re-runs octave when a .m file changes.
#
# Every rebuild writes to $(BUILDLOG) rather than the terminal: backgrounded in
# the terminal you edit in, a chatty loop scribbles over the editor's screen on
# every save. Only a change in pass/fail state is announced, so a run of broken
# saves says so once instead of once a second.
watch:
# One watcher per directory. Two of them race on the same aux files and both
# truncate the log, so refuse to start rather than corrupt a build. A pidfile
# left behind by a killed watcher is stale, not a conflict -- overwrite it.
	@if [ -s $(WATCHPID) ] && kill -0 "$$(cat $(WATCHPID))" 2>/dev/null; then \
	  echo "watcher already running (pid $$(cat $(WATCHPID))) -- \`make stop\` first"; \
	  exit 1; \
	fi; \
	rm -f $(WATCHPID)
	@echo "watching for changes -- build output in $(BUILDLOG); Ctrl-C, or \`make stop\` from another terminal"
	@echo $$$$ > $(WATCHPID); trap 'rm -f $(WATCHPID) $(BUILDTMP); exit 0' INT TERM; \
	failed=0; while true; do \
	  if $(MAKE) --no-print-directory all > $(BUILDTMP) 2>&1; then \
	    if [ -s $(BUILDTMP) ]; then mv -f $(BUILDTMP) $(BUILDLOG); else rm -f $(BUILDTMP); fi; \
	    [ "$$failed" = 1 ] && echo "build OK"; failed=0; \
	  else \
	    mv -f $(BUILDTMP) $(BUILDLOG); \
	    [ "$$failed" = 0 ] && echo "build FAILED -- see $(BUILDLOG)"; failed=1; \
	  fi; \
	  sleep 1; \
	done

# Stop a `make watch` started anywhere -- another terminal, a backgrounded job
# you can no longer Ctrl-C, or one orphaned by a closed shell.
stop:
	@if [ -s $(WATCHPID) ] && kill -0 "$$(cat $(WATCHPID))" 2>/dev/null; then \
	  kill "$$(cat $(WATCHPID))" && echo "stopped watcher $$(cat $(WATCHPID))"; \
	  rm -f $(WATCHPID); \
	else \
	  rm -f $(WATCHPID); echo "no watcher running"; \
	fi

# Open the PDF in a viewer that picks up each rebuild. Run in a second
# terminal alongside `make watch`.
view: $(DOC).pdf
	$(VIEWER) $(DOC).pdf

clean:
	latexmk -C $(DOC).tex

distclean: clean
	rm -rf output $(PLOTFIGS) $(BUILDLOG) $(BUILDTMP) $(WATCHPID)
