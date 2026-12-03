.PHONY: run test clean

run:
	./run_project.sh python

test:
	python3 -m unittest -v test_python_code.py

clean:
	rm -rf results __pycache__ *.pyc
