# image-checker
A little tool to check the contents of docker images


## Why?

Sometimes you want to check why certain libs are used and by whom. We usually
do this by tools like `ldd` that list shared objects used by a binary.

However, most production images don't have these kinds of tools installed so if you
want to analyze them you would have to build another image that has them installed and then mount the image you want to check.

Which is precisely what the `image-checker` does for you:
1. It downloads the image you want to check
2. Exports the image as a tar file
3. Runs another docker image with all the tools you need
4. Mounts the tar file and allows you to extract and analyze


## How to use

1. Build the image-checker image
```
./build.sh
```
2. Run it on an image you want to check, e.g.
```
./image-checker.sh ubuntu
```
(this will launch a shell to the `/image` directory)
3. Extract the image
```
extract
```
(this will put all files of the image into the /image directory)
4. Check files, e.g.
```
ldd /image/bin/df
	linux-vdso.so.1 (0x0000ffff99a05000)
	libc.so.6 => /lib/aarch64-linux-gnu/libc.so.6 (0x0000ffff997c0000)
	/lib/ld-linux-aarch64.so.1 (0x0000ffff999c0000)
```

**CAVEAT**
The image is not chrooted because we still need the `ldd` tools in the path.
The output of `ldd` will list libraries as they would be if the image were chrooted.
E.g. `libc.so.6 => /lib/aarch64-linux-gnu/libc.so.6` refers to `/image/lib/aarch64-linux-gnu/libc.so.6`

