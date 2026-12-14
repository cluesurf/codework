# MicroPython built-in mip package manifest (package.json):
# {
#   "urls": [["hello_demo.py", "hello_demo.py"]],
#   "version": "0.1.0"
# }
# Install from host: mpremote mip install ./package.json
# Install on device:
#   import mip
#   mip.install("hello-demo")


def main():
    print("hello-demo")


if __name__ == "__main__":
    main()
