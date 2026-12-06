.PHONY: all setup restore
all: setup
	bash antivirusd.sh files malicious 5

setup:
	mkdir -p malicious
restore: setup	
	bash restore.sh files malicious
	