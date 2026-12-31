.PHONY: all FORCE

all: README.md

README.md: guessinggame.sh makefile FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "Generated on: $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@echo "" >> README.md
	@echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "" >> README.md
	@echo "A Bash program that asks the user to guess the number of files in the current directory." >> README.md

FORCE:

